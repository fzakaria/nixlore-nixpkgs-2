From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Wed, 10 May 2023 22:05:05 +0000
Message-ID: <225143.rc1190433959@nixpkgs.nixlore.dev>
In-Reply-To: <225143.patch.25f705da1208@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev> <225143.patch.25f705da1208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#discussion_r1190433959
X-GitHub-Login: SuperSandro2000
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

please keep pname clear of the enabled plugins
