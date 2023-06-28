From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recyclarr: init at 5.1.0
Date: Wed, 28 Jun 2023 00:29:45 +0000
Message-ID: <240119.rc1244517221@nixpkgs.nixlore.dev>
In-Reply-To: <240119.rc1244371735@nixpkgs.nixlore.dev>
References: <240119@nixpkgs.nixlore.dev> <240119.rc1244371735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240119#discussion_r1244517221
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/recyclarr/default.nix b/pkgs/tools/video/recyclarr/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
> +  buildInputs = [ icu zlib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp recyclarr $out/bin

Can't get symlinking to work here - it builds but the target of the symlink (ie `src`) is no longer accessible after the build finishes. Keeping the `cp` command here so that the binary is copied into `$out` and accessible after build finishes/ is cleaned up. 

The usage here is modeled after some of the [trivial examples on nixpkgs manual](https://github.com/NixOS/nixpkgs/blob/e7a84def4794fb783ec907440541697e7b9c7945/pkgs/development/web/bun/default.nix#L47) as well as more complicated packages such as [radarr](https://github.com/NixOS/nixpkgs/blob/da0a385a5e720b8dfb422e4f6a1c466b001e4089/pkgs/servers/radarr/default.nix) which is a similar program to recyclarr (ie a C# program distributed as a binary from a GitHub release)

For what it's worth - `install` (from `coreutils`) may work here, similar to how it is used by [Bun](https://github.com/NixOS/nixpkgs/blob/e7a84def4794fb783ec907440541697e7b9c7945/pkgs/development/web/bun/default.nix#L47) to copy a downloaded binary into the final build (but symlinking not working for me)
