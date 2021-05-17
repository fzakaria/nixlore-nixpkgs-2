From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbook: mark as broken
Date: Mon, 17 May 2021 15:19:28 +0000
Message-ID: <123374.rc633626590@nixpkgs.nixlore.dev>
In-Reply-To: <123374.patch.35dcb0fe1661@nixpkgs.nixlore.dev>
References: <123374@nixpkgs.nixlore.dev> <123374.patch.35dcb0fe1661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123374#discussion_r633626590
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
> @@ -65,5 +65,7 @@ buildGoModule rec {
>      license = licenses.agpl3;
>      maintainers = with maintainers; [ mmahut _1000101 ];
>      platforms = platforms.unix;
> +    # go dependency tecbot/gorocksdb requires rocksdb 5.x but nixpkgs has only rocksdb 6.x
> +    broken = true;

```suggestion
    # go dependency tecbot/gorocksdb requires rocksdb 5.x but nixpkgs has only rocksdb 6.x
    # issue in upstream can be tracked here: https://github.com/trezor/blockbook/issues/617
    broken = true;
```
