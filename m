From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Fri, 26 Aug 2022 14:41:57 +0000
Message-ID: <173225.rc956116849@nixpkgs.nixlore.dev>
In-Reply-To: <173225.rc950957498@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.rc950957498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r956116849
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, libuuid
> +, openjdk11
> +, gperftools
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Surelog";
> +  version = "2022.05.15";

Yes, the name should be lowercased. Note that GitHub is actually case-insensitive when doing clones, so simply setting `pname = "surelog";` and then `fetchFromGitHub { repo = pname; }` will work fine and you don't need to duplicate the two, but honestly I don't think that duplication matters much, the repository name is extremely unlikely to change.
