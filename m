From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 01:27:32 +0000
Message-ID: <176464.rc891834967@nixpkgs.nixlore.dev>
In-Reply-To: <176464@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891834967
X-GitHub-Login: jtojnar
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

I wonder about how this composes – if one needs to specify more stuff in cross file. At minimum, we should probably mention that this sets `--cross-file` in the docs.
