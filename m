From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Sun, 03 Jul 2022 18:52:42 +0000
Message-ID: <179817.rc912523682@nixpkgs.nixlore.dev>
In-Reply-To: <179817.rc912523339@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.rc912523339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r912523682
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    gst-plugins-good
> +    gst-plugins-bad
> +    gst-plugins-ugly
> +    gst-libav
> +  ]);
> +
> +  # delete unused postinstall.py line
> +  patchPhase = ''

Actually, the script is needed for [compiling GSettings schemas](https://gitlab.gnome.org/YaLTeR/video-trimmer/-/blob/fe64a108f1bf7b57d4bc7d7dc456034c30b0fdea/build-aux/meson/postinstall.py#L19). How can it work without it?
