From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: fix generated pkg-config file
Date: Mon, 06 Jul 2020 15:50:07 +0000
Message-ID: <92307.rc450316396@nixpkgs.nixlore.dev>
In-Reply-To: <92307.patch.5b37e8cf1a96@nixpkgs.nixlore.dev>
References: <92307@nixpkgs.nixlore.dev> <92307.patch.5b37e8cf1a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92307#discussion_r450316396
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jsoncpp/default.nix b/pkgs/development/libraries/jsoncpp/default.nix
> @@ -28,10 +28,16 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ cmake python validatePkgConfig ];
>  
> -  # fix inverted sense in isAnyCharRequiredQuoting on arm. See: https://github.com/open-source-parsers/jsoncpp/pull/1120
> -  patches = stdenv.lib.optionals (stdenv.isAarch64 || stdenv.isAarch32) [
> +  patches = [
> +    # Fix generation of pkg-config file (https://github.com/open-source-parsers/jsoncpp/pull/1199)
> +    (fetchpatch {
> +      url = "https://github.com/lopsided98/jsoncpp/commit/b05a21342a646a986b11c28ba6b19665756d21d2.patch";

We could just replace it with a project link, since it is now part of the project git repo:

```suggestion
      url = "https://github.com/open-source-parsers/jsoncpp/commit/b05a21342a646a986b11c28ba6b19665756d21d2.patch";
```
