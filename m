From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.5.4 -> 4.6.0, add aarch64 support
Date: Mon, 06 Jun 2022 04:10:26 +0000
Message-ID: <176476.rc889808801@nixpkgs.nixlore.dev>
In-Reply-To: <176476.patch.b5ad148a637e@nixpkgs.nixlore.dev>
References: <176476@nixpkgs.nixlore.dev> <176476.patch.b5ad148a637e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176476#discussion_r889808801
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -1,28 +1,47 @@
> [...]
> +  desktopItem = makeDesktopItem {
> +    desktopName = "Whalebird";
> +    genericName = "An Electron based Mastodon client for Windows, Mac and Linux";
> +    categories = [ "Network" ];
> +    exec = "@out@/bin/whalebird";
> +    icon = "whalebird";
> +    name = "whalebird";
> +  };

```suggestion
  desktopItem = [
    (makeDesktopItem {
      desktopName = "Whalebird";
      comment = meta.description;
      categories = [ "Network" ];
      exec = "whalebird";
      icon = "whalebird";
      name = "whalebird";
    })
  ];
```

Generally, the `desktopItem` structure should be a list. Also, I've replaced the `genericName` part with `comment`, as the package meta description kind of matches the previous content. You can still use `genericName`, but try to make into something shorter (like "Mastodon Client").
