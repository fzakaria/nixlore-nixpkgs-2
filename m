From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Mon, 15 May 2023 11:56:35 +0000
Message-ID: <225143.rc1193731454@nixpkgs.nixlore.dev>
In-Reply-To: <225143.rc1190433959@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev> <225143.rc1190433959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#discussion_r1193731454
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -0,0 +1,244 @@
> [...]
> +
> +  invalidPlugins = lib.subtractLists (lib.attrNames validPlugins) selectedPlugins;
> +in
> +  assert lib.assertMsg (invalidPlugins == [])
> +    "Invalid gst-plugins-rs plugin${lib.optionalString (lib.length invalidPlugins > 1) "s"}: ${lib.concatStringsSep ", " invalidPlugins}";
> +
> +stdenv.mkDerivation rec {
> +  pname = "gst-plugins-rs${lib.optionalString (plugins != null) ("-" + lib.concatStringsSep "-" selectedPlugins)}";

I added that so I could easily see what plugins it was testing in build output and from the store path

I'm not that attached to it, though, so I've now removed it
