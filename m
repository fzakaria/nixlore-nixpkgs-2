From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnitrokey: fix build on darwin
Date: Mon, 03 Jul 2023 08:38:01 +0000
Message-ID: <241180.rc1250490279@nixpkgs.nixlore.dev>
In-Reply-To: <241180.patch.ab3332501062@nixpkgs.nixlore.dev>
References: <241180@nixpkgs.nixlore.dev> <241180.patch.ab3332501062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241180#discussion_r1250490279
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnitrokey/default.nix b/pkgs/development/libraries/libnitrokey/default.nix
> @@ -11,12 +11,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      repo = "libnitrokey";
>      rev = "v${finalAttrs.version}";
> +  } // (if stdenv.isDarwin then {
> +    # On OSX, libnitrokey depends on a custom version of hidapi in a submodule.
> +    # Monitor https://github.com/Nitrokey/libnitrokey/issues/140 to see if we
> +    # can remove this Darwin-only branch.
> +    hash = "sha256-4PEZ31QyVOmdhpKqTN8fwcHoLuu+w+OJ3fZeqwlE+io=";
> +    fetchSubmodules = true;

Could we set `fetchSubmodules` everywhere? Having multiple hashes could break automatic updates.
