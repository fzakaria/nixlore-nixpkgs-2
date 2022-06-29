From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Wed, 29 Jun 2022 18:14:41 +0000
Message-ID: <179582.rc910267034@nixpkgs.nixlore.dev>
In-Reply-To: <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
References: <179582@nixpkgs.nixlore.dev> <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582#discussion_r910267034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -1,49 +1,55 @@
> [...]
> -          else if stdenv.hostPlatform.system == "i686-linux" then false
> -          else throw "Parallels Tools for Linux only support {x86-64,i686}-linux targets";
> +let
> +  aarch64 = stdenv.hostPlatform.system == "aarch64-linux";
> +  x86_64 = stdenv.hostPlatform.system == "x86_64-linux";
> +  i686 = stdenv.hostPlatform.system == "i686-linux";
> +  _ = if (aarch64 || x86_64 || i686) then true
> +      else throw "Parallels Tools for Linux only supports {aarch64,x86_64,i686}-linux targets";

Please use assert instead.
