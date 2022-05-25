From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Wed, 25 May 2022 20:22:53 +0000
Message-ID: <153665.rc882084394@nixpkgs.nixlore.dev>
In-Reply-To: <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r882084394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -1,48 +1,55 @@
> [...]
> +  _ = if (aarch64 || x86_64 || i686) then true
> +      else throw "Parallels Tools for Linux only supports {aarch64,x86_64,i686}-linux targets";
>  in
>  stdenv.mkDerivation rec {
> -  version = "${prl_major}.2.1-41615";
> -  prl_major = "12";
> +  version = "${prl_major}.1.1-51537";
> +  prl_major = "17";

Can't we use lib.versionsMajor here?
