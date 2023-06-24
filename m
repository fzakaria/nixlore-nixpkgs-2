From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenv: init at 2.3.21
Date: Sat, 24 Jun 2023 06:55:33 +0000
Message-ID: <239499.rc1240621857@nixpkgs.nixlore.dev>
In-Reply-To: <239499.patch.082e33ccdea0@nixpkgs.nixlore.dev>
References: <239499@nixpkgs.nixlore.dev> <239499.patch.082e33ccdea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239499#discussion_r1240621857
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyenv/default.nix b/pkgs/development/tools/pyenv/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  makeFlags = ["-C" "src"];
> +
> +  installPhase = ''
> +    mkdir -p "$out"
> +    cp -R bin "$out/bin"
> +    cp -R libexec "$out/libexec"
> +    cp -R plugins "$out/plugins"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p "$out"
    cp -R bin "$out/bin"
    cp -R libexec "$out/libexec"
    cp -R plugins "$out/plugins"
    
    runHook postInstall
  '';
```
please add runHook
