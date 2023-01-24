From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 20:59:23 +0000
Message-ID: <212328.rc1085916881@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085916881
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,271 @@
> [...]
> +        flutter-deps = filterAttrs (name: pkg: isAttrs pkg && hasAttr "outPath" pkg) (args.deps or (callPackage ./deps.nix { }));
> +
> +        toolchainArch = if hostPlatform.isx86_64 then "amd64" else if hostPlatform.isAarch64 then "aarch64" else throws "Unsupported platform";
> +        interpreter = "ld-linux-${hostPlatform.parsed.cpu.arch}.so.2";
> +
> +        src = stdenvNoCC.mkDerivation {
> +          pname = "flutter-engine-src";
> +          inherit version;

version = builtins.substring 0 7 args.version;
