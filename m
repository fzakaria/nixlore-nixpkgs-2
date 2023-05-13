From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 16:36:46 +0000
Message-ID: <231127.rc1193011671@nixpkgs.nixlore.dev>
In-Reply-To: <231127.rc1193002008@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.rc1193002008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193011671
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/default.nix b/pkgs/development/tools/misc/unixbench/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    libGL
> +  ];
> +
> +  runtimeDependencies = [
> +    coreutils
> +    nettools
> +    glibc
> +    gcc

> No, not `buildPackages`, since the case to avoid is having a `cc` running on `buildPlatform`. I think it should be `pkgsHostHost`, but I could still be wrong.

It should be `pkgsHostTarget` since the `gcc` is supposed to compile that simple file for the same architecture, which means the host and target platform of it matches the host platform of unixbench (similar to [buildInputs](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#var-stdenv-buildInputs)), and we only need to consider that far for gcc because it has ability to do cross compilation, am I right?

I have a headache now.
