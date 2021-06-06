From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: init at 0.8.0
Date: Sun, 06 Jun 2021 01:40:03 +0000
Message-ID: <125884.rc646058178@nixpkgs.nixlore.dev>
In-Reply-To: <125884.patch.afb3f23075f6@nixpkgs.nixlore.dev>
References: <125884@nixpkgs.nixlore.dev> <125884.patch.afb3f23075f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125884#discussion_r646058178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qxmpp/default.nix b/pkgs/development/libraries/qxmpp/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ]
> +  ++ lib.optionals withGstreamer (with gst_all_1; [
> +    pkg-config
> +    gstreamer
> +    gst-plugins-bad
> +    gst-plugins-base
> +    gst-plugins-good
> +  ]);

```suggestion
  ] ++ lib.optionals withGstreamer (with gst_all_1; [
    pkg-config
  ]);
  
  buildInputs = lib.optionals withGstreamer [
    gstreamer
    gst-plugins-bad
    gst-plugins-base
    gst-plugins-good
  ];
```
