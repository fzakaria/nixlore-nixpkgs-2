From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leanify: init at unstable-2022-12-04
Date: Sun, 26 Mar 2023 21:12:28 +0000
Message-ID: <223300.rc1148647005@nixpkgs.nixlore.dev>
In-Reply-To: <223300.patch.49fc798b2510@nixpkgs.nixlore.dev>
References: <223300@nixpkgs.nixlore.dev> <223300.patch.49fc798b2510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223300#discussion_r1148647005
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/leanify/default.nix b/pkgs/tools/misc/leanify/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "7847668ac5bf0df1d940b674bc8b907bd1b37044";
> +    hash = "sha256-KxVV7AW9sEfH4YTPDfeJk7fMMGh0eSkECXM/Mv9XqBA=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp leanify $out/bin/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
  
    mkdir -p $out/bin
    cp leanify $out/bin/
  
    runHook postInstall
  '';
```
