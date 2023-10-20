From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Fri, 20 Oct 2023 20:59:20 +0000
Message-ID: <206472.rc1367480184@nixpkgs.nixlore.dev>
In-Reply-To: <206472.patch.f2fb24e097b9@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev> <206472.patch.f2fb24e097b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#discussion_r1367480184
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decker/package.nix b/pkgs/by-name/de/decker/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    patchShebangs ./scripts/*
> +  '';
> +
> +  buildPhase = ''
> +    make lilt
> +    make decker
> +    make docs
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    make lilt
    make decker
    make docs
    runHook postBuild
  '';
```
