From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: apply patch fixing exception during cross-compilation
Date: Sat, 16 Apr 2022 04:56:37 +0000
Message-ID: <168753.rc851586177@nixpkgs.nixlore.dev>
In-Reply-To: <168753.patch.e91229bf25f2@nixpkgs.nixlore.dev>
References: <168753@nixpkgs.nixlore.dev> <168753.patch.e91229bf25f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168753#discussion_r851586177
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -58,6 +58,13 @@ python3.pkgs.buildPythonApplication rec {
>      # unsandboxed non-NixOS builds, see:
>      # https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-711051774
>      ./boost-Do-not-add-system-paths-on-nix.patch
> +
> +    # https://github.com/mesonbuild/meson/pull/9841
> +    # cross-compilation fix
> +    (fetchpatch {
> +      url = "https://github.com/mesonbuild/meson/pull/9841/commits/266e8acb5807b38a550cb5145cea0e19545a21d7.patch";

Probably better to use direct commit link: `https://github.com/mesonbuild/meson/commit/266e8acb5807b38a550cb5145cea0e19545a21d7.patch`

The PR links sometimes cause issues (do not recall the details).
