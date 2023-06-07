From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherance: 1.7.0 -> 1.8.0
Date: Wed, 07 Jun 2023 15:30:36 +0000
Message-ID: <236384.rc1221801355@nixpkgs.nixlore.dev>
In-Reply-To: <236384.patch.a1768a41da3b@nixpkgs.nixlore.dev>
References: <236384@nixpkgs.nixlore.dev> <236384.patch.a1768a41da3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236384#discussion_r1221801355
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -4,21 +4,21 @@
> [...]
> +    hash = "sha256-l62k7aFyKfYWO+Z85KR8tpwts28pamINHYp/oKuHkhc=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoTarball {
> -    inherit src;
> -    name = "${pname}-${version}";
> -    sha256 = "sha256-qLrX3X8wgNrI8G0RgWydVA35cdxcblSUxTKHty+eCds=";
> +    src = finalAttrs.src;

```suggestion
    inherit (finalAttrs) src;
```
