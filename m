From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Mon, 13 Nov 2023 17:06:19 +0000
Message-ID: <260580.rc1391413841@nixpkgs.nixlore.dev>
In-Reply-To: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1391413841
X-GitHub-Login: SuperSandro2000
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

Why do we place things in opt?
