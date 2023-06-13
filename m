From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 13 Jun 2023 22:51:48 +0000
Message-ID: <231951.rc1228778705@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1228368521@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1228368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1228778705
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,67 @@
> [...]
> +, binutils-unwrapped
> +, sbsigntool
> +, rustPlatform
> +, fetchFromGitHub
> +, lib
> +}:
> +let
> +  uefiPkgs = import ../../../../. {

> It looks like you don't use uefiPkgs for anything other than the hostPlatform of buildRustPackage. So really all that's needed is a uefi-targeted rustc, not a full nixpkgs, right?

Yes, I only need a `rustc` able to cross-compile code to a UEFI target.

> If so, we should be able to sidestep the whole debate over what nixpkgs' uefi triple is, because we don't really need one. We just need a rustc, not a complete packageset.

Do you mean to introduce cross compilation logic without reusing `crossSystem` and a different `stdenv` ?
