From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-cloud-music-gtk: init at 1.2.2
Date: Wed, 10 Nov 2021 08:50:31 +0000
Message-ID: <145320.rc746364429@nixpkgs.nixlore.dev>
In-Reply-To: <145320.patch.7148439d8965@nixpkgs.nixlore.dev>
References: <145320@nixpkgs.nixlore.dev> <145320.patch.7148439d8965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145320#discussion_r746364429
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    gst-plugins-bad
> +    gst-plugins-ugly
> +  ]);
> +
> +  postPatch = ''
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp ${desktopItem} $out/share/applications/netease-cloud-music-gtk.desktop

you should be able to just

```
cp netease-cloud-music-gtk.desktop $out/share/applications/netease-cloud-music-gtk.desktop
```

since the file is part of the repo
