From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Thu, 18 Jan 2024 01:32:22 +0000
Message-ID: <258995.rc1456707822@nixpkgs.nixlore.dev>
In-Reply-To: <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev> <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#discussion_r1456707822
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oreo-cursors-plus/package.nix b/pkgs/by-name/or/oreo-cursors-plus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +        ruby generator/convert.rb
> +        make build
> +      '';
> +
> +    installPhase = ''
> +      install -dm 755 $out/share/icons
> +      cp -dr --no-preserve='ownership' ./dist/* $out/share/icons/
> +    '';

Maybe something like this would be possible?

```suggestion
    installPhase = ''
      runHook preInstall
    
      mkdir -p $out/share
      mv ./dist $out/share/icons
      
      runHook postInstall
    '';
```
