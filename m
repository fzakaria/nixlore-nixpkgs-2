From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 05:48:50 +0000
Message-ID: <94268.rc463417158@nixpkgs.nixlore.dev>
In-Reply-To: <94268.patch.8cb4bd7186a3@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev> <94268.patch.8cb4bd7186a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#discussion_r463417158
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cramfsprogs/default.nix b/pkgs/os-specific/linux/cramfsprogs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  patches = [ ./include-sysmacros.patch ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +
> +    mv cramfsck $out/bin/
> +    mv mkcramfs $out/bin/

```suggestion
    install --target $out/bin -D cramfsck mkcramfs
```
