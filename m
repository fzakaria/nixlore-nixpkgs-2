From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootiso: add missing dependencies
Date: Mon, 14 Jun 2021 13:01:32 +0000
Message-ID: <126767.rc650925893@nixpkgs.nixlore.dev>
In-Reply-To: <126767.patch.fb754bad11af@nixpkgs.nixlore.dev>
References: <126767@nixpkgs.nixlore.dev> <126767.patch.fb754bad11af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126767#discussion_r650925893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/bootiso/default.nix b/pkgs/tools/cd-dvd/bootiso/default.nix
> @@ -5,13 +5,20 @@
> [...]
>  , gnugrep # We can't use busybox's 'grep' as it doesn't support perl '-P' expressions.
>  }:
>  
> +let path = lib.makeBinPath [
> +  bc jq coreutils util-linux wimlib
> +  file syslinux gnugrep busybox
> +]; in
> +

```suggestion
```
