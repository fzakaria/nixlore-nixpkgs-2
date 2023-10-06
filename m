From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candy-icons: init at unstable-2023-12-31
Date: Fri, 06 Oct 2023 17:25:34 +0000
Message-ID: <259294.rc1349106897@nixpkgs.nixlore.dev>
In-Reply-To: <259294.r1662400266@nixpkgs.nixlore.dev>
References: <259294@nixpkgs.nixlore.dev> <259294.r1662400266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259294#discussion_r1349106897
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/candy-icons/default.nix b/pkgs/data/icons/candy-icons/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "bcf24f3308cc5e39f3e7d1bb43cb26f627f9ba8f";
> +    sha256 = "sha256-NCXxH04GvrPE5mQO7JrU6SkjA+BaZokhyjKsm8m9p3g=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons/candy-icons
> +    cp -r . $out/share/icons/candy-icons
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/share/icons/candy-icons
    cp -r . $out/share/icons/candy-icons
    
    runHook postInstall
  '';
```
See: https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases
