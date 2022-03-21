From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: unbreak build for 1.65 and 1.66
Date: Mon, 21 Mar 2022 20:36:15 +0000
Message-ID: <163216.rc831520993@nixpkgs.nixlore.dev>
In-Reply-To: <163216.patch.45adfd577c2f@nixpkgs.nixlore.dev>
References: <163216@nixpkgs.nixlore.dev> <163216.patch.45adfd577c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163216#discussion_r831520993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -126,6 +126,13 @@ stdenv.mkDerivation {
>      stripLen = 1;
>      extraPrefix = "libs/context/";
>    })
> +  # Fix compiler warning with GCC >= 8; TODO: patch may apply to older versions
> +  ++ optional (versionAtLeast version "1.65" &&
> +               versionOlder version "1.67") (fetchpatch {

```suggestion
  ++ optional (versionAtLeast version "1.65" && versionOlder version "1.67")
    (fetchpatch {
```
