From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 18:45:20 +0000
Message-ID: <241741.rc1254800852@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.a31e2342b4fe@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.a31e2342b4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254800852
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -6,83 +6,92 @@
> [...]
> +        install -Dm644 -t $doc/share/doc/$pname-$version/html ./langref.html
> +      '';
> +
> +      installCheckPhase = ''
> +        $out/bin/zig test --cache-dir "$TMPDIR" -I $src/test $src/test/behavior.zig
> +      '';
> +
> +      passthru.buildZigPackage = callPackage ../../../build-support/zig/build-zig-package/default.nix {

stdenv should probably also be overridden, maybe we should use `import` instead of `callPackage` here to make sure that
