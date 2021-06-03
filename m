From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f2c: init at 20200916
Date: Thu, 03 Jun 2021 10:47:17 +0000
Message-ID: <125360.rc644689081@nixpkgs.nixlore.dev>
In-Reply-To: <125360.patch.992720abb87a@nixpkgs.nixlore.dev>
References: <125360@nixpkgs.nixlore.dev> <125360.patch.992720abb87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125360#discussion_r644689081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/f2c/default.nix b/pkgs/development/tools/f2c/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/man/man1
> +    install -m755 f2c $out/bin
> +    install -m755 xsum $out/bin
> +    install f2c.1t $out/share/man/man1

```suggestion
    mkdir -p $out/bin
    install -m755 f2c $out/bin
    install -m755 xsum $out/bin
    installManPage f2c.1
```
