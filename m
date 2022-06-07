From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Tue, 07 Jun 2022 21:49:50 +0000
Message-ID: <176464.rc891737959@nixpkgs.nixlore.dev>
In-Reply-To: <176464.r998884241@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.r998884241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891737959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -92,7 +95,24 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      rm $out/nix-support/propagated-build-inputs
> -  '';
> +  '' + lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) (
> +    let
> +      crossFile = writeText "cross-file.conf" ''
> +        [binaries]
> +        # fixes errors such as
> +        # [Errno 8] Exec format error: './gdk3-scan'

I think we should change the comment to mention that we want to choose the binary for the right platform when cross compiling.
