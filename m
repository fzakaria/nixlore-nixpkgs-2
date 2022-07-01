From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika: init at 0.0.12
Date: Fri, 01 Jul 2022 14:04:41 +0000
Message-ID: <179763.rc911994182@nixpkgs.nixlore.dev>
In-Reply-To: <179763.rc911596223@nixpkgs.nixlore.dev>
References: <179763@nixpkgs.nixlore.dev> <179763.rc911596223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179763#discussion_r911994182
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pika/default.nix b/pkgs/tools/misc/pika/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pika";
> +  version = "0.0.12";
> +
> +  src = fetchurl {
> +    url = "https://github.com/superhighfives/${pname}/releases/download/${version}/Pika-${version}.dmg";

In theory, it could be. But, I have no experience on building an xcodeproj. I tried to build it with xcbuildhook. It segfaults.
```
/nix/store/3m12kq2gfxsszqqhcfcfj6r4n4dxx2qj-hook/nix-support/setup-hook: line 1:  6020 Segmentation fault: 11  xcodebuild SYMROOT=$PWD/Products OBJROOT=$PWD/Intermediates $xcbui>
```
