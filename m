From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Sat, 23 Jan 2021 21:33:20 +0000
Message-ID: <110595.rc563201988@nixpkgs.nixlore.dev>
In-Reply-To: <110595.patch.59fb4293fc2c@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev> <110595.patch.59fb4293fc2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#discussion_r563201988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -59,12 +73,18 @@ mkDerivation rec {
>      qtquickcontrols2
>      qtgraphicaleffects
>      qtkeychain
> -  ] ++ lib.optional stdenv.isDarwin qtmacextras;
> +  ] ++ lib.optional stdenv.isDarwin qtmacextras
> +    ++ lib.optionals voipSupport voipDeps;

```suggestion
    ++ lib.optionals voipSupport (with gst_all_1; [
      gstreamer
      gst-plugins-base
      gst-plugins-good
      gst-plugins-bad
      libnice
  ]);
```

I think this is even cleaner because we do not introduce a variable and let in block.
