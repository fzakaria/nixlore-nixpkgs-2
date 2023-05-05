From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvncserver: make systemd support optional
Date: Fri, 05 May 2023 08:09:18 +0000
Message-ID: <230053.rc1185811903@nixpkgs.nixlore.dev>
In-Reply-To: <230053.patch.7e0b4143ee9e@nixpkgs.nixlore.dev>
References: <230053@nixpkgs.nixlore.dev> <230053.patch.7e0b4143ee9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230053#discussion_r1185811903
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvncserver/default.nix b/pkgs/development/libraries/libvncserver/default.nix
> @@ -8,6 +8,7 @@
>  , zlib
>  , libgcrypt
>  , libpng
> +, withSystemd ? stdenv.isLinux

```suggestion
, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
```
