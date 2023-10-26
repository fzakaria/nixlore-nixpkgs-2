From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Thu, 26 Oct 2023 09:57:07 +0000
Message-ID: <260580.rc1372904519@nixpkgs.nixlore.dev>
In-Reply-To: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1372904519
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,167 @@
> [...]
> -      --replace /opt/viber/Viber $out/opt/viber/Viber \
> -      --replace /usr/share/ $out/share/
> -  '';
> +          wrapProgram $out/opt/viber/Viber \
> +          --set QT_PLUGIN_PATH "$out/opt/viber/plugins" \
> +          --set QML2_IMPORT_PATH "$out/opt/viber/qml" \
> +          --set XDG_DATA_DIRS "out/share" \
> +          --set GST_PLUGIN_SYSTEM_PATH "${gstreamerPluginPath}" \

```suggestion
          --set GST_PLUGIN_SYSTEM_PATH "${gstreamerPluginPath}"
```
