From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 29 Jul 2022 14:26:38 +0000
Message-ID: <170215.rc933329240@nixpkgs.nixlore.dev>
In-Reply-To: <170215.patch.5d64ebd9366a@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev> <170215.patch.5d64ebd9366a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933329240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -77,6 +86,9 @@ stdenv.mkDerivation {
>      license = licenses.gpl3Plus;
>      platforms = platforms.all;
>      maintainers = with maintainers; [ vrthra oxij ];
> +    broken =
> +      # see comment above in patches section
> +      stdenv.hostPlatform.isPower64 && lib.strings.versionOlder version "6.0";

```suggestion
    # see comment above in patches section
    broken = stdenv.hostPlatform.isPower64 && lib.strings.versionOlder version "6.0";
```
