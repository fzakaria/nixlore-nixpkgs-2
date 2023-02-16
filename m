From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-voice-note: init at 5.10.22
Date: Thu, 16 Feb 2023 01:32:31 +0000
Message-ID: <216424.rc1107915112@nixpkgs.nixlore.dev>
In-Reply-To: <216424.patch.52972d8c8109@nixpkgs.nixlore.dev>
References: <216424@nixpkgs.nixlore.dev> <216424.patch.52972d8c8109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216424#discussion_r1107915112
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-voice-note/default.nix b/pkgs/desktops/deepin/apps/deepin-voice-note/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cmakeFlags = [ "-DVERSION=${version}" ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${dde-qt-dbus-factory}/include/libdframeworkdbus-2.0";
> +
> +  # qt5integration must be placed before qtsvg in QT_PLUGIN_PATH
> +  qtWrapperArgs = [
> +    "--prefix QT_PLUGIN_PATH : ${qt5integration}/${qtbase.qtPluginPrefix}"
> +    "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${gstPluginPath}"

According to `doc/languages-frameworks/gnome.section.md`, Setup hooks of `gst_all_1.gstreamer` will populate the `GST_PLUGIN_SYSTEM_PATH_1_0`, so no need to manually construct it here?
