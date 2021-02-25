From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-deb: 1.24.0 -> 1.29.1 + build fix
Date: Thu, 25 Feb 2021 07:57:05 +0000
Message-ID: <114311.rc582615034@nixpkgs.nixlore.dev>
In-Reply-To: <114311.rc582613803@nixpkgs.nixlore.dev>
References: <114311@nixpkgs.nixlore.dev> <114311.rc582613803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114311#discussion_r582615034
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-deb/default.nix b/pkgs/tools/package-management/cargo-deb/default.nix
> @@ -8,24 +8,26 @@
> [...]
>    preCheck = ''
>      substituteInPlace tests/command.rs \
> -      --replace 'target/debug' "target/${rust.toRustTarget stdenv.buildPlatform}/debug"
> +      --replace 'target/debug' "target/${rust.toRustTarget stdenv.buildPlatform}/release"
> +
> +    # This is an FHS specific assert depending on glibc location
> +    substituteInPlace src/dependencies.rs \
> +      --replace 'assert!(deps.iter().any(|d| d.starts_with("libc")));' '// no libc assert here'

It's detected at build time, during the test. Nothing changes for runtime here.
