From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Mon, 04 Jul 2022 11:51:42 +0000
Message-ID: <179817.rc912926563@nixpkgs.nixlore.dev>
In-Reply-To: <179817.rc912523339@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.rc912523339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r912926563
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

This will just install the schemas uncompiled, which will break at runtime:

```ShellSession
$ exa -T result/share/gsettings-schemas/
result/share/gsettings-schemas
└── video-trimmer-0.7.1
   └── glib-2.0
      └── schemas
         └── org.gnome.gitlab.YaLTeR.VideoTrimmer.gschema.xml
```

You need to add dependencies listed by `postinstall.py` to `nativeBuildInputs`.
