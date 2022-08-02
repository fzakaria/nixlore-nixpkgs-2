From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.4.0
Date: Tue, 02 Aug 2022 13:25:11 +0000
Message-ID: <181948.rc935593282@nixpkgs.nixlore.dev>
In-Reply-To: <181948.rc933809188@nixpkgs.nixlore.dev>
References: <181948@nixpkgs.nixlore.dev> <181948.rc933809188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181948#discussion_r935593282
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
> @@ -0,0 +1,183 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, symlinkJoin
> +, withDebug ? false
> +, commonCxxFlags ? ""
> +, debugCxxFlags ? ""

Thanks a lot, I'll look into that. Surprisingly, though, `system-features` cannot be overriden via `--option` on a NixOS system, but can be on a non-NixOS one. And do I understand correctly that these flags can only be set to **both** a package and its dependencies?

EDIT: by dependencies I mean both `buildInputs` and `nativeBuildInputs`.
