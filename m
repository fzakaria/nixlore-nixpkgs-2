From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_11: init
Date: Sat, 05 Aug 2023 15:21:44 +0000
Message-ID: <247259.rc1285074201@nixpkgs.nixlore.dev>
In-Reply-To: <247259.rc1285067235@nixpkgs.nixlore.dev>
References: <247259@nixpkgs.nixlore.dev> <247259.rc1285067235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247259#discussion_r1285074201
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +  preBuild = ''
> +    export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
> +  '';
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/zig test --cache-dir "$(mktemp -d)" -I $src/test $src/test/behavior.zig

Strange. I have run ripgrep inside Emacs and it returned different results:

- [mktemp: 451](https://binshare.net/EpNeP37xKStOeikx9K3w)
- [tmpdir: 457](https://binshare.net/MNil3wsf4Ej3SzLQ5MqW)

Also, I don't know in full detail about the warrants of Nix, but I prefer not to include randomness even if not harmful.
