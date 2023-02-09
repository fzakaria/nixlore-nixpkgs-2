From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strip-nondeterminism: fix build
Date: Thu, 09 Feb 2023 13:42:54 +0000
Message-ID: <215488.rc1101478908@nixpkgs.nixlore.dev>
In-Reply-To: <215488.patch.18d1c014bfa4@nixpkgs.nixlore.dev>
References: <215488@nixpkgs.nixlore.dev> <215488.patch.18d1c014bfa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215488#discussion_r1101478908
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -17,6 +17,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-N1HH+6jbyDHLjXzIr/IQNUWbjOUVXviwiAon0ChHXzs=";
>    };
>  
> +  patches = [
> +    # Backport fix to identification for pyzip files.
> +    # Needed for strip-nondeterminism.
> +    # https://salsa.debian.org/reproducible-builds/strip-nondeterminism/-/issues/20
> +    ./pyzip.patch

Maybe pull it from here:

https://github.com/file/file/commit/dc71304b3b1fd2ed5f7098d59fb7f6ef10cfdc85
