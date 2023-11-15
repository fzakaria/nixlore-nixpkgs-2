From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Wed, 15 Nov 2023 11:41:55 +0000
Message-ID: <260580.rc1394087130@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1391413841@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1391413841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1394087130
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix b/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +      wrapProgram $out/opt/viber/Viber \
> +      --set QT_PLUGIN_PATH "$out/opt/viber/plugins" \
> +      --set QML2_IMPORT_PATH "$out/opt/viber/qml" \
> +      --prefix XDG_DATA_DIRS : "$out/share" \
> +      --set GST_PLUGIN_SYSTEM_PATH "${gstreamerPluginPath}"
> +
> +      ln -s $out/opt/viber/Viber $out/bin/Viber

Leftover from original derivation.

EDIT:
Actually an artifact of running `dpkg-deb`. I think keeping the original folder structure may be useful. Got any suggestions?
