From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 17:03:46 +0000
Message-ID: <241741.rc1254704411@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254704411
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}@attrs:
> +
> +stdenv.mkDerivation (attrs // {
> +  inherit strictDeps enableParallelBuilding;
> +  nativeBuildInputs = [ zig ] ++ nativeBuildInputs;
> +
> +  postConfigure = attrs.postConfigure or ''
> +    export HOME=$(mktemp -d)

maybe this should be moved into `buildPhase` instead, so people can override `postConfigure` without any issues
