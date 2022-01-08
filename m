From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Sat, 08 Jan 2022 08:15:01 +0000
Message-ID: <153665.rc780645532@nixpkgs.nixlore.dev>
In-Reply-To: <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r780645532
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -1,48 +1,55 @@
> [...]
> -    x64 = if stdenv.hostPlatform.system == "x86_64-linux" then true
> -          else if stdenv.hostPlatform.system == "i686-linux" then false
> -          else throw "Parallels Tools for Linux only support {x86-64,i686}-linux targets";
> +let
> +  aarch64 = stdenv.hostPlatform.system == "aarch64-linux";
> +  x86_64 = stdenv.hostPlatform.system == "x86_64-linux";
> +  i686 = stdenv.hostPlatform.system == "i686-linux";
> +  _ = if (aarch64 || x86_64 || i686) then true

This won't fire at all, because the language is lazy. You could use `assert (aarch64 || x86_64 || i686)`somewhere in the derivation instead, say `unpackPhase = assert (aarch64 || x86_64 || i686); ''....'';`. This also ensures that `meta` can be evaluated even on a wrong platform.
