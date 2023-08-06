From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gst_all_1.gst-plugins-good: add temporary patch for qt5
Date: Sun, 06 Aug 2023 06:56:54 +0000
Message-ID: <247430.rc1285162782@nixpkgs.nixlore.dev>
In-Reply-To: <247430.patch.6907e205c7be@nixpkgs.nixlore.dev>
References: <247430@nixpkgs.nixlore.dev> <247430.patch.6907e205c7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247430#discussion_r1285162782
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -60,6 +61,16 @@ stdenv.mkDerivation rec {
>      hash = "sha256-tnsxMTpUxpKbgpadQdPP3y9Y21c/tfSR5rul2ErqB3g=";
>    };
>  
> +  patches = lib.optionals qt5Support [

Ideally, I think this kind of patches should be applied no matter what, to make sure they don't bit rot. However, since this change is targeting `staging-next`, perhaps it _is_ the right thing to do, though I'm not sure. If that's indeed the case, a comment should explain the situation, and hopefully on the next update people will remember to check whether the patch is still required, and if yes whether it still applies.
