From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 01:29:28 +0000
Message-ID: <176464.rc891835733@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc891834967@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc891834967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891835733
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -101,6 +105,28 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    let
> +      crossFile = writeText "cross-file.conf" ''
> +        [binaries]
> +        exe_wrapper = ${lib.escapeShellArg (stdenv.targetPlatform.emulator buildPackages)}
> +      '';
> +      crossHook = writeText "crossHook" ''
> +        add_meson_exe_wrapper_cross_flag() {
> +          mesonFlagsArray+=(--cross-file=${crossFile})

`--cross-file` can be specified multiple times, newest invocations will override the older ones 
(we actually specify a cross-file in make-derivation.nix already)
