From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine64: improve Darwin support
Date: Wed, 16 Feb 2022 09:21:34 +0000
Message-ID: <160256.rc807711234@nixpkgs.nixlore.dev>
In-Reply-To: <160256.rc807689481@nixpkgs.nixlore.dev>
References: <160256@nixpkgs.nixlore.dev> <160256.rc807689481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256#discussion_r807711234
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -15,9 +15,24 @@ let
> [...]
>    prevConfigFlags = configureFlags;
> +  setupHook = makeSetupHook {
> +    name = "darwin-mingw-hook";
> +    substitutions = {
> +      darwinSuffixSalt = stdenv.cc.suffixSalt;
> +      mingwGccsSuffixSalts = map (gcc: gcc.suffixSalt) mingwGccs;
> +    };
> +  } ./setup-hook.sh;

Arguably the variable name here could also include Darwin
