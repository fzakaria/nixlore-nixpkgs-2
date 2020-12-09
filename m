From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: manpage location, app icon
Date: Wed, 09 Dec 2020 03:18:37 +0000
Message-ID: <105450.rc538974659@nixpkgs.nixlore.dev>
In-Reply-To: <105450.patch.aee55259f9a4@nixpkgs.nixlore.dev>
References: <105450@nixpkgs.nixlore.dev> <105450.patch.aee55259f9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105450#discussion_r538974659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -55,20 +57,22 @@ python3.pkgs.buildPythonApplication rec {
>  
>    postInstall = ''
>      rmdir $libdir/mcomix/mcomix
> -    cp man/* $out/share/man/man1/
> +    installManPage man/*
> +    mv $out/share/man/man1/mcomix.1 $out/share/man/man1/${pname}.1

```suggestion
    mv man/mcomix.1 man/${pname}.1
    installManPage man/*
```

I am not sure if this messes with compression or anything else.
