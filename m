From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinc: init at 0.3.5
Date: Fri, 18 Nov 2022 01:14:06 +0000
Message-ID: <197566.rc1025895115@nixpkgs.nixlore.dev>
In-Reply-To: <197566.patch.a79bf2bfeafb@nixpkgs.nixlore.dev>
References: <197566@nixpkgs.nixlore.dev> <197566.patch.a79bf2bfeafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197566#discussion_r1025895115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +    npmDepsHash = "sha256-Ao/kDryui4thurqap/d/+82z058HoF2ZJSVKQqVwfVg=";
> +
> +    CYPRESS_INSTALL_BINARY = 0; # cypress tries to download binaries otherwise
> +
> +    installPhase = ''
> +      mkdir -p $out/share
> +      cp -a dist $out/share/zinc-ui

```suggestion
      mv dist $out/share/zinc-ui
```
should be faster on same filesystem
