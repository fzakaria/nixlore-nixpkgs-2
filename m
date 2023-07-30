From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fflinuxprint: init at 1.1.3-4
Date: Sun, 30 Jul 2023 10:17:51 +0000
Message-ID: <245727.rc1278543878@nixpkgs.nixlore.dev>
In-Reply-To: <245727.patch.5cfd2d03aa84@nixpkgs.nixlore.dev>
References: <245727@nixpkgs.nixlore.dev> <245727.patch.5cfd2d03aa84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245727#discussion_r1278543878
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fflinuxprint/default.nix b/pkgs/misc/cups/drivers/fflinuxprint/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out
> +    mv etc $out
> +    mv usr/lib $out
> +    mkdir -p $out/share/cups/model
> +    mv usr/share/ppd/fujifilm/* $out/share/cups/model
> +    runHook postInstall
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/cups/model
    mv {etc,usr/lib} $out
    mv usr/share/ppd/fujifilm/* $out/share/cups/model
    
    runHook postInstall
  '';
```
