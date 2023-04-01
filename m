From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 01 Apr 2023 17:33:07 +0000
Message-ID: <224248.rc1155147079@nixpkgs.nixlore.dev>
In-Reply-To: <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1155147079
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +   makeFlags = [ "PREFIX=$(out)" ];
> +
> +   desktopItems = makeDesktopItem rec {
> +     name = pname;
> +     exec = name;
> +     icon = name;
> +     desktopName = name;

This is simpler and more clear:

```suggestion
   desktopItems = makeDesktopItem {
     name = pname;
     exec = pname;
     icon = pname;
     desktopName = pname;
```

`name` is confusing since that can be a drv attr with a very different meaning.
