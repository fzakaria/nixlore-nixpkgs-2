From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmate-sh: init at 1.0.2
Date: Sat, 21 Jan 2023 08:12:22 +0000
Message-ID: <211819.rc1083260782@nixpkgs.nixlore.dev>
In-Reply-To: <211819.patch.5c01c6a97607@nixpkgs.nixlore.dev>
References: <211819@nixpkgs.nixlore.dev> <211819.patch.5c01c6a97607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211819#discussion_r1083260782
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmate-sh/default.nix b/pkgs/tools/misc/rmate-sh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildPhase = ''
> +    true
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -a rmate $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 rmate $out/bin/rmate
    runHook postInstall
  '';
```
