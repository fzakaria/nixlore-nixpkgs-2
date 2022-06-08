From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 01:24:42 +0000
Message-ID: <176464.rc891833851@nixpkgs.nixlore.dev>
In-Reply-To: <176464@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891833851
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -101,6 +105,28 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +        }
> +        preConfigureHooks+=(add_meson_exe_wrapper_cross_flag)
> +      '';
> +    in
> +
> +    if (stdenv.buildPlatform != stdenv.hostPlatform) then
> +      makeSetupHook { name = "mesonCrossEmulatorWrapper"; } crossHook
> +    else "";

Maybe make this `throw` so that people do not accidentally introduce empty string to inputs, which could be an issue if we ever decide to be more strict about inputs (cannot find the relevant PR now).
