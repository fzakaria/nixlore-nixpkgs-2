From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sun, 28 Aug 2022 16:17:57 +0000
Message-ID: <167249.rc956751316@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r956751316
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    hash = "sha256-YaW05CIuwvfzREBKKjTenpSxqz3X/QuDlyenLslTihI=";
> +  };
> +
> +  postInstall = ''
> +    mv $out/${python3.sitePackages}/app/static $out/${python3.sitePackages}/app/static_runtime
> +
> +    # FIXME: Is it possible to specify dataDir from service configuration here?
> +    ln -s /var/lib/whoogle-search/static $out/${python3.sitePackages}/app/static

```suggestion
```
"The install phase is responsible for installing the package in the Nix store under $out" (nixpkgs manual).
The package itself should not depend on a particular data or configuration directory (AFAIK).
