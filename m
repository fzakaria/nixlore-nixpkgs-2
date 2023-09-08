From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldacbt: Mark as littleEndian-only
Date: Fri, 08 Sep 2023 14:05:42 +0000
Message-ID: <253986.rc1319918928@nixpkgs.nixlore.dev>
In-Reply-To: <253986.rc1319901175@nixpkgs.nixlore.dev>
References: <253986@nixpkgs.nixlore.dev> <253986.rc1319901175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253986#discussion_r1319918928
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ldacbt/default.nix b/pkgs/development/libraries/ldacbt/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>      description = "AOSP libldac dispatcher";
>      homepage    = "https://github.com/EHfive/ldacBT";
>      license     = licenses.asl20;
> -    platforms   = platforms.all;
> +    platforms   = platforms.littleEndian;

Comment added:

```nix
# libldac code detects & #error's out on non-LE byte order
```
