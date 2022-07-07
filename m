From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Thu, 07 Jul 2022 16:09:00 +0000
Message-ID: <180299.rc916051406@nixpkgs.nixlore.dev>
In-Reply-To: <180299.r1031832025@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.r1031832025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r916051406
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/darwin.nix b/pkgs/development/web/bun/darwin.nix
> @@ -0,0 +1,32 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +  buildInputs = [ unzip openssl stdenv.cc.cc.lib ];
> +
> +  installPhase = ''
> +     mkdir -p $out/bin
> +     cp ./bun-darwin-${dist.arch}/bun $out/bin/bun
> +  '';

```suggestion
  installPhase = ''
     runHook preInstall
     install -D ./bun-darwin-${dist.arch}/bun $out/bin/bun
     runHook postInstall
  '';
```
