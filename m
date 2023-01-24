From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 21:43:57 +0000
Message-ID: <212328.rc1085969756@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085967648@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085967648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085969756
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,271 @@
> [...]
> +, git
> +, gclient-wrapped
> +}@pkgs:
> +with lib;
> +let
> +  # Get this from "flutter doctor"
> +  version = "857bd6b74c5eb56151bfafe91e7fa6a82b6fee25";
> +  sha256 = "sha256-+661KBEcyNj1t0h9rp1kM+hv1DdI/pxxnrJtHihnXyc=";

Manually updating it with `nix-shell -p flutter -c "flutter doctor -v"` and finding the line which says the engine version. However, I plan on explicitly setting the flutter tool to use `nixpkgs`'s version via the arguments with the wrapper in a later PR.
