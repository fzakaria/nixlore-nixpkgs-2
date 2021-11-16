From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: init at 2.2.0
Date: Tue, 16 Nov 2021 18:26:44 +0000
Message-ID: <138975.rc750550406@nixpkgs.nixlore.dev>
In-Reply-To: <138975.patch.6e80ca346635@nixpkgs.nixlore.dev>
References: <138975@nixpkgs.nixlore.dev> <138975.patch.6e80ca346635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138975#discussion_r750550406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sydbox/default.nix b/pkgs/os-specific/linux/sydbox/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      perl
> +      which
> +    ];
> +
> +  enableParallelBuilding = true;
> +
> +  configureFlags = [ ]
> +    ++ lib.optionals installTests [ "--enable-installed-tests"

```suggestion
  configureFlags = lib.optionals installTests [
    "--enable-installed-tests"
```

This could be simplified like this.
