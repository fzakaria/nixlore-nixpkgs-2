From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gst_all_1.gst-plugins-good: add temporary patch for qt5
Date: Sun, 06 Aug 2023 11:51:43 +0000
Message-ID: <247430.rc1285206397@nixpkgs.nixlore.dev>
In-Reply-To: <247430.rc1285162782@nixpkgs.nixlore.dev>
References: <247430@nixpkgs.nixlore.dev> <247430.rc1285162782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247430#discussion_r1285206397
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -60,6 +61,16 @@ stdenv.mkDerivation rec {
>      hash = "sha256-tnsxMTpUxpKbgpadQdPP3y9Y21c/tfSR5rul2ErqB3g=";
>    };
>  
> +  patches = lib.optionals qt5Support [

Yep, it was conditional to spare rebuilds in the current staging-next cycle. I would have made a separate PR to staging to undo the conditional patch, but I don't imagine this will need to be here long and so didn't really bother

I'll update the comment to make the situation clearer, though, because it could definitely be clearer on why it is conditional and when it can be removed

I already have in my notes to test the various flags during version bumps, so we'll know pretty quick when it's no longer needed since the build will fail due to being unable to apply the patch (most notably of nheko, which requires `qt5Support` on gst-plugins-good) (edit: also I've subscribed to the upstream MR to know when it is merged and already get notifications on release)
