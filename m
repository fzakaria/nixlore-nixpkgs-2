From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip3: fix build on darwin
Date: Tue, 07 Jun 2022 02:29:15 +0000
Message-ID: <176346.rc890711328@nixpkgs.nixlore.dev>
In-Reply-To: <176346.patch.9e1c3c79b34f@nixpkgs.nixlore.dev>
References: <176346@nixpkgs.nixlore.dev> <176346.patch.9e1c3c79b34f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176346#discussion_r890711328
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip3/default.nix b/pkgs/tools/compression/bzip3/default.nix
> @@ -28,15 +28,14 @@ stdenv.mkDerivation rec {
> [...]
>      description = "A better and stronger spiritual successor to BZip2";
>      homepage = "https://github.com/kspalaiologos/bzip3";
>      changelog = "https://github.com/kspalaiologos/bzip3/blob/${src.rev}/NEWS";
>      license = lib.licenses.lgpl3Plus;
>      maintainers = with lib.maintainers; [ dotlambda ];
> -    # upstream supports Darwin but I couldn't get it to work
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```
