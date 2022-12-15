From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pkgsMusl.bluez: fix build
Date: Thu, 15 Dec 2022 14:24:33 +0000
Message-ID: <206237.rc1049702643@nixpkgs.nixlore.dev>
In-Reply-To: <206237.patch.1f4ef318897f@nixpkgs.nixlore.dev>
References: <206237@nixpkgs.nixlore.dev> <206237.patch.1f4ef318897f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206237#discussion_r1049702643
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -29,6 +30,13 @@ in stdenv.mkDerivation rec {
>      sha256 = "sha256-Of6mS1kMlJKYSgwnqJ/CA+HNx0hmCG77j0aYZ3qytXQ=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Should probably have a comment that it's required for the musl build to succeed, so it's clear when it can be removed.
