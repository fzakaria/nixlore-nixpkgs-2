From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Bibata cursors update at 2021-12-07
Date: Tue, 07 Dec 2021 22:05:14 +0000
Message-ID: <149456.rc764397157@nixpkgs.nixlore.dev>
In-Reply-To: <149456.patch.0a0749e8e76c@nixpkgs.nixlore.dev>
References: <149456@nixpkgs.nixlore.dev> <149456.patch.0a0749e8e76c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149456#discussion_r764397157
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [ libXcursor libX11 libpng ];
> +
> +  propagatedBuildInputs = [ pillow ];
> +
> +  pythonImportsCheck = [ "clickgen" ];
> +
> +  postInstall = ''
> +    cp clickgen/xcursorgen.so $out/${python.sitePackages}/clickgen/xcursorgen.so

Does this work?
```suggestion
    install -m644 clickgen/xcursorgen.so $out/${python.sitePackages}/clickgen/xcursorgen.so
```
