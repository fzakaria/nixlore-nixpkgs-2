From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Mon, 02 May 2022 22:20:28 +0000
Message-ID: <103909.rc863231029@nixpkgs.nixlore.dev>
In-Reply-To: <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
References: <103909@nixpkgs.nixlore.dev> <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909#discussion_r863231029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transgui/default.nix b/pkgs/applications/networking/p2p/transgui/default.nix
> @@ -1,28 +1,34 @@
> [...]
> -    -L${stdenv.cc.cc.lib}/lib
> -    -lX11 -lglib-2.0 -lgtk-x11-2.0 -lgdk-x11-2.0
> -    -lgdk_pixbuf-2.0 -lpango-1.0 -latk-1.0 -lcairo -lc -lcrypto
> -  ";
> +  NIX_LDFLAGS = ''
> +    -L${stdenv.cc.cc.lib}/lib -lX11 -lglib-2.0 -lgtk-x11-2.0
> +    -lgdk-x11-2.0 -lgdk_pixbuf-2.0 -lpango-1.0 -latk-1.0 -lcairo
> +    -lc -lcrypto'';

```suggestion
    -L${stdenv.cc.cc.lib}/lib -lX11 -lglib-2.0 -lgtk-x11-2.0
    -lgdk-x11-2.0 -lgdk_pixbuf-2.0 -lpango-1.0 -latk-1.0 -lcairo
    -lc -lcrypto
  '';
```
Is there no easier way to do this?
