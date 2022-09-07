From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Wed, 07 Sep 2022 03:20:43 +0000
Message-ID: <173225.rc964344610@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.16f8a4b3e70f@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.16f8a4b3e70f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r964344610
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/uhdm/default.nix b/pkgs/applications/science/logic/uhdm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, python3
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "UHDM";
> +  version = "2022.05.15";

There is now a tag [v0.9.1.37](https://github.com/chipsalliance/UHDM/releases/tag/v0.9.1.37) in UHDM.

So we can have here a proper version
```nix
version = "0.9.1.37";
# and below
src = ... {
    ref = "v${version}";
};
```
