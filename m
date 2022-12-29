From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 29 Dec 2022 16:07:40 +0000
Message-ID: <207188.rc1059035952@nixpkgs.nixlore.dev>
In-Reply-To: <207188.rc1055854876@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.rc1055854876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1059035952
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rkm-codes/default.nix b/pkgs/development/python-modules/rkm-codes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  # this has a circular dependency on quantiphy
> +  preBuild = ''
> +    sed -i '/quantiphy/d' ./setup.py
> +  '';
> +
> +  # tests require quantiphy import
> +  doCheck = false;

Circular dependencies are always a pain. There were some workarounds present involving setting `doCheck = false;` in `python-modules.nix` and then inherit `doCheck`. Like for `sanic`:

```nix
  pytest-sanic = callPackage ../development/python-modules/pytest-sanic {
    sanic = self.sanic.override { doCheck = false; };
  };
```

Often there is not much value.
