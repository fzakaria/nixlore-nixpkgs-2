From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Thu, 04 Mar 2021 13:23:28 +0000
Message-ID: <114436.rc587465030@nixpkgs.nixlore.dev>
In-Reply-To: <114436.rc587458109@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev> <114436.rc587458109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#discussion_r587465030
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    name   = "${pname}-${version}";
> +    url    = "https://github.com/gvolpe/BeautyLine/releases/download/${version}/BeautyLine.tar.gz";
> +    sha256 = "0s9zpxh8s93awnkw30xnxmpnqsw6wx1fvyvjh33fs3r40vv7lxgg";
> +  };
> +
> +  nativeBuildInputs = [ gtk3 ];
> +
> +  propagatedBuildInputs = [ gnome-icon-theme hicolor-icon-theme ];

@romildo any ideas what Nix package corresponds to `ubuntu-mono`? It's the only one missing:

```
Symlinking parent icon themes...
  theme: BeautyLine
    parent: breeze      -> /nix/store/mgs1gzdsdwd4646apylcbhbc574p7rxd-breeze-icons-5.78.0/share/icons/breeze
    parent: gnome       -> /nix/store/n1kbpz5g9nqi9bxphy2b31cnzswrh7g8-gnome-icon-theme-3.12.0/share/icons/gnome
    parent: ubuntu-mono ->
    parent: Mint-X      -> /nix/store/mcjmxinqv9qbg2rw28hzc5rja2hcgydz-mint-x-icons-1.5.5/share/icons/Mint-X
    parent: elementary  -> /nix/store/723qlccpwlfj4cql93r7qk0q9sy3yy4i-elementary-icon-theme-5.3.1/share/icons/elementary
    parent: hicolor     -> /nix/store/flx78mblhi7nlryyrzgwg42giw99sb7s-hicolor-icon-theme-0.17/share/icons/hicolor
```

I tried `ubuntu-themes` without success.
