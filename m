From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 00:03:43 +0000
Message-ID: <176464.rc891800034@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc891618048@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc891618048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891800034
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -92,7 +95,24 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  '';
> +  '' + lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) (
> +    let
> +      crossFile = writeText "cross-file.conf" ''
> +        [binaries]
> +        # fixes errors such as
> +        # [Errno 8] Exec format error: './gdk3-scan'
> +        exe_wrapper = ${lib.escapeShellArg (stdenv.targetPlatform.emulator buildPackages)}

done
