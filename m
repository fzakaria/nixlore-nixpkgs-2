From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: apply patch fixing exception during cross-compilation
Date: Sat, 16 Apr 2022 12:32:44 +0000
Message-ID: <168753.rc851623273@nixpkgs.nixlore.dev>
In-Reply-To: <168753.rc851586177@nixpkgs.nixlore.dev>
References: <168753@nixpkgs.nixlore.dev> <168753.rc851586177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168753#discussion_r851623273
X-GitHub-Login: Mindavi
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

oops, yes I should. Didn't notice I used a PR link
