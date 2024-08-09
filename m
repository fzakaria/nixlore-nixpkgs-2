From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Fri, 09 Aug 2024 03:38:03 +0000
Message-ID: <209794.rc1710652241@nixpkgs.nixlore.dev>
In-Reply-To: <209794.rc1503304417@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev> <209794.rc1503304417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#discussion_r1710652241
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbar/package.nix b/pkgs/by-name/xb/xbar/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  sourceRoot = "xbar.app";
> +
> +  nativeBuildInputs = [ undmg ];
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications/xbar.app
> +    cp -R . $out/Applications/xbar.app
> +  '';

@Janik-Haag means:
```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/Applications/xbar.app
    cp -R . $out/Applications/xbar.app
    
    runHook postInstall
  '';
```
