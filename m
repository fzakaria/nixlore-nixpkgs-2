From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: add update script, and 1.5.3 -> 1.5.4
Date: Wed, 17 Mar 2021 17:39:02 +0000
Message-ID: <116466.rc596245981@nixpkgs.nixlore.dev>
In-Reply-To: <116466.rc596111957@nixpkgs.nixlore.dev>
References: <116466@nixpkgs.nixlore.dev> <116466.rc596111957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116466#discussion_r596245981
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/update-1.5.py b/pkgs/development/compilers/julia/update-1.5.py
> @@ -0,0 +1,22 @@
> [...]
> +import requests
> +import subprocess
> +
> +latest = requests.get("https://api.github.com/repos/JuliaLang/julia/releases/latest").json()["tag_name"]
> +assert latest[0] == "v"
> +major, minor, patch = latest[1:].split(".")
> +assert major == "1"
> +# When a new minor version comes out we'll have to refactor/copy this update script.

Yeah, this is only meant to indicate that a future 1.x version may have a completely different .nix file which may be structured differently. Realistically there should likely be enough overlap for the same logic to be reused. The asserts are meant to be for defensive coding.
