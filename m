From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbreak xine-lib, xine-ui and dvdstyler
Date: Tue, 08 Feb 2022 21:43:01 +0000
Message-ID: <158703.rc802083603@nixpkgs.nixlore.dev>
In-Reply-To: <158703.rc802072189@nixpkgs.nixlore.dev>
References: <158703@nixpkgs.nixlore.dev> <158703.rc802072189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158703#discussion_r802083603
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xine-lib/default.nix b/pkgs/development/libraries/xine-lib/default.nix
> @@ -33,7 +35,21 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-71GyHRDdoQRfp9cRvZFxz9rwpaKHQjO88W/98o7AcAU=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

I checked upstream Mercurial repo and they do have those changes in their tree.

libcaca fix is https://sourceforge.net/p/xine/xine-lib-1.2/ci/3f383e140270cd45448bd9ebaa08232579e1c1af/

ffmpeg fix is https://sourceforge.net/p/xine/xine-lib-1.2/ci/4e5ad7ebed6111ba9e1ea2eab4a6b94477b066a8/

So we'll probably be able to remove those patches with the next release.
