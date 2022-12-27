From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumanpp: unbreak on aarch64-darwin
Date: Tue, 27 Dec 2022 12:28:09 +0000
Message-ID: <207937.rc1057650788@nixpkgs.nixlore.dev>
In-Reply-To: <207937.rc1057635636@nixpkgs.nixlore.dev>
References: <207937@nixpkgs.nixlore.dev> <207937.rc1057635636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207937#discussion_r1057650788
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/jumanpp/default.nix b/pkgs/tools/text/jumanpp/default.nix
> @@ -9,7 +9,22 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  patches = [ ./0001-Exclude-all-tests-from-the-build.patch ];
> +  patches = [
> +    ./0001-Exclude-all-tests-from-the-build.patch
> +    # https://github.com/ku-nlp/jumanpp/pull/132
> +    (fetchpatch {
> +      url = "https://github.com/ku-nlp/jumanpp/commit/cc0d555287c8b214e9d6f0279c449a4e035deee4.patch";

Without this patch, the third fetchpatch would be rejected.
