From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Mon, 14 Aug 2023 09:05:17 +0000
Message-ID: <242943.rc1293197025@nixpkgs.nixlore.dev>
In-Reply-To: <242943.patch.817353588ebd@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev> <242943.patch.817353588ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#discussion_r1293197025
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/g4music/default.nix b/pkgs/applications/audio/g4music/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    gst-plugins-good
> +    gstreamer
> +  ]);
> +
> +  meta = with lib; {
> +    description = "A beautiful, fast, fluent, light weight music player written in GTK4";
> +    homepage = "https://gitlab.gnome.org/neithern/g4music";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
going by <https://gitlab.gnome.org/neithern/g4music/-/blob/master/COPYING> and meson.build, unless you saw the author say "gpl3 _or later_" somewhere in which case `gpl3Plus`.
