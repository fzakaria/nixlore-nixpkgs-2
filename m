From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: fix build, binaries and udev rules
Date: Tue, 14 Jun 2022 19:05:51 +0000
Message-ID: <177658.rc897227015@nixpkgs.nixlore.dev>
In-Reply-To: <177658.patch.7b074066b69e@nixpkgs.nixlore.dev>
References: <177658@nixpkgs.nixlore.dev> <177658.patch.7b074066b69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177658#discussion_r897227015
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
> @@ -90,6 +101,17 @@ stdenv.mkDerivation rec {
> [...]
> +  # and gstreamer paths.
> +  GI_TYPELIB_PATH = "${placeholder "out"}/lib/girepository-1.0";
> +  GST_PLUGIN_SYSTEM_PATH_1_0 = "${placeholder "out"}/lib/gstreamer-1.0";
> +
> +  QT_PLUGIN_PATH = "${qtbase.bin}/${qtbase.qtPluginPrefix}";
> +
> +  preFixup = ''
> +    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")

Why is this needed?
