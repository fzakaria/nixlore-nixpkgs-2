From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 01:38:10 +0000
Message-ID: <176464.rc891839144@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc891833851@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc891833851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891839144
X-GitHub-Login: Artturin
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

done and added a example to the docs
