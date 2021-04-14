From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 04:49:29 +0000
Message-ID: <117881.c819225077@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-819225077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> overall lgtm as long as all the tests pass.
> 
> could we keep the update script though? the following should do (untested):
> 
> ```python
> #!/usr/bin/env nix-shell
> #!nix-shell -i python3 -p python3 python3Packages.requests
> 
> import os
> import re
> import requests
> import subprocess
> 
> latest = requests.get("https://api.github.com/repos/JuliaLang/julia/releases/latest").json()["tag_name"]
> assert latest[0] == "v"
> major, minor, patch = latest[1:].split(".")
> assert major == "1"
> # When a new minor version comes out we'll have to refactor/copy this update script.
> assert minor == "6"
> 
> sha256 = subprocess.check_output(["nix-prefetch-url", "--unpack", f"https://github.com/JuliaLang/julia/releases/download/v{major}.{minor}.{patch}/julia-{major}.{minor}.{patch}-full.tar.gz"], text=True).strip()
> 
> nix_path = os.path.join(os.path.dirname(__file__), "1.6.nix")
> nix0 = open(nix_path, "r").read()
> nix1 = re.sub("version = \".*\";", f"version = \"{latest[1:]}\";", nix0)
> nix2 = re.sub("src_sha256 = \".*\";", f"src_sha256 = \"{sha256}\";", nix1)
> open(nix_path, "w").write(nix2)
> ```
> 
> with the `src_sha256` refactored as suggested in the review.

I really would prefer to drop it as I think it offers very little improvement in convenience at the cost of additional maintenance and fragility. We do have update scripts elsewhere in the Nixpkgs source tree, but most of them are for more complex projects. What I mean by this is that for Julia the process is actually fairly simple and [standard in relationship to what one would have to do for any package](https://nixos.org/manual/nixpkgs/stable/#sec-source-hashes): 1.) Go to download page for the URL 2.) Run `nix-prefetch-url` 3.) Update the version number in `X.Y.nix` and copy in the hash. It does not take any special knowledge really as any Nixpkgs maintainer or contributor should be familiar with the process. The update script instead depends on the format of the upstream JSON, constrains the format of `X.Y.nix` since changes in syntax could break it (just like your edit suggestion regarding `src_sha256` demonstrated) as it just like a C macro is largely unaware of the underlying syntax of what it is modifying, only supports one release unless we make it more complex, and lastly it is easy to forget about its existence and update “manually” and then we have the expression and update script out of sync. Given this line of reasoning, I came to the conclusion that dropping it would be a sane thing to do.
