From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: set correct name and version for derivation
Date: Sat, 25 Feb 2023 05:06:55 +0000
Message-ID: <218162.rc1117867587@nixpkgs.nixlore.dev>
In-Reply-To: <218162.patch.0467f6d76f42@nixpkgs.nixlore.dev>
References: <218162@nixpkgs.nixlore.dev> <218162.patch.0467f6d76f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218162#discussion_r1117867587
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -49,28 +49,39 @@ let
> [...]
> +  });
> +
> +  fhsUserEnvAnkiWithVersion = fhsUserEnvAnki.overrideAttrs (oldAttrs: {
> +    # buildFHSUserEnv doesn't have an easy way to set the version of the
> +    # resulting derivation, so we manually override it here.  This makes
> +    # it clear to end users the version of anki-bin.  Without this, users
> +    # might assume anki-bin is an old version of Anki.
> +    name = "${pname}-${version}";

This line changes the resulting name of the derivation from `anki` to `anki-bin-2.1.60`.

I don't have a strong opinion whether the derivation should be named `anki-2.1.60` or `anki-bin-2.1.60`.  I'd be fine with either.  (But I do feel strongly that the version should be included.)
