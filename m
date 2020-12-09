From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vncdo: 0.11.2 -> 0.12.0
Date: Wed, 09 Dec 2020 01:45:06 +0000
Message-ID: <106380.rc538941176@nixpkgs.nixlore.dev>
In-Reply-To: <106380.rc538934929@nixpkgs.nixlore.dev>
References: <106380@nixpkgs.nixlore.dev> <106380.rc538934929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106380#discussion_r538941176
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/vncdo/default.nix b/pkgs/tools/admin/vncdo/default.nix
> @@ -1,26 +1,26 @@
> [...]
>      twisted
>      pexpect
>      nose
>      ptyprocess
>    ];
>  
> -  doCheck = false;
> +  doCheck = !isPy27;

Yes, but we can still call this package with e.g. `python2Packages.vncdo`
```
vncdo/python2-and-3-support [$] ❯ nix build -f . python2Packages.vncdo -L
python2.7-vncdo> Sourcing python-remove-tests-dir-hook
python2.7-vncdo> Sourcing python-catch-conflicts-hook.sh
python2.7-vncdo> Sourcing python-remove-bin-bytecode-hook.sh
```
