From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 13:15:44 +0000
Message-ID: <241741.rc1254422860@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254422860
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postConfigure = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  buildPhase = attrs.buildPhase or ''
> +    runHook preBuild
> +    zig build -Drelease-safe -Dcpu=baseline

This command line should be user-configurable (with a default value). Something like `zigBuildFlags = attrs.zigBuildFlags or [ . . . ];`
