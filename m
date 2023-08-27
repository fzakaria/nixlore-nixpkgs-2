From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: add `$GDK_PIXBUF_MODULE_FILE` to wrapper
Date: Sun, 27 Aug 2023 06:08:12 +0000
Message-ID: <251452.rc1306605819@nixpkgs.nixlore.dev>
In-Reply-To: <251452.rc1306601180@nixpkgs.nixlore.dev>
References: <251452@nixpkgs.nixlore.dev> <251452.rc1306601180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251452#discussion_r1306605819
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -20,12 +22,18 @@ symlinkJoin {
>      fcitx5-configtool
>    ] ++ addons;
>  
> +  buildInputs = [
> +    gdk-pixbuf

Yeah, thinking about it you're right. Tbh, I'm still not completely clear on this issue, because `$GDK_PIXBUF_MODULE_FILE` is not even set on my system. 

But when `fcitx5` is run outside of a service, it just works anyways. So I guess it's being set somewhere, and that's somehow not being triggered inside the service.

For now I'm adding this to my home-manager:

```nix
home.sessionVariables =
  let
    loadersCache = pkgs.gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
      extraLoaders = [ pkgs.librsvg ];
    };
  in
  {
    GDK_PIXBUF_MODULE_FILE = "${loadersCache}";
  };
```

It's not a very nix-ish thing to do, but I guess it's fine for now.
