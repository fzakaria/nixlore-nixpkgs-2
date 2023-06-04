From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sun, 04 Jun 2023 01:17:00 +0000
Message-ID: <167249.rc1216019606@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r1216019606
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  postInstall = ''
> +    mv $out/${python3.sitePackages}/app/static $out/${python3.sitePackages}/app/static_runtime
> +
> +    # FIXME: Is it possible to specify dataDir from service configuration here?
> +    ln -s /var/lib/whoogle-search/static $out/${python3.sitePackages}/app/static
> +  '';
> +
> +  # Disable tests because they require network connection

```suggestion
  # Require network
```
