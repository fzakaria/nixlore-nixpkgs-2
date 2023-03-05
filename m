From: "duxovni" <duxovni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Sun, 05 Mar 2023 10:57:26 +0000
Message-ID: <206472.rc1125642384@nixpkgs.nixlore.dev>
In-Reply-To: <206472.r1325193845@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev> <206472.r1325193845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#discussion_r1125642384
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/decker/default.nix b/pkgs/applications/misc/decker/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    install -Dm0755 ./c/build/decker -t $out/bin
> +    install -Dm0644 ./syntax/vim/ftdetect/lil.vim -t $out/etc/xdg/vim/ftdetect
> +    install -Dm0644 ./syntax/vim/syntax/lil.vim -t $out/etc/xdg/vim/syntax
> +    install -Dm0644 ./examples/decks/*.deck -t $out/share/decker/examples/decks
> +    install -Dm0644 ./examples/lilt/*.lil -t $out/share/lilt/examples
> +
> +    mkdir -p $out/share/doc
> +    cp -r ./docs/* $out/share/doc

```suggestion
    mkdir -p $out/share/doc/decker
    cp -r ./docs/* ./examples $out/share/doc/decker
```
