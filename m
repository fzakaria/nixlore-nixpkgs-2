From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: allow cross-compilation
Date: Wed, 23 Feb 2022 01:58:24 +0000
Message-ID: <161176.rc812505117@nixpkgs.nixlore.dev>
In-Reply-To: <161176.patch.1986e432438e@nixpkgs.nixlore.dev>
References: <161176@nixpkgs.nixlore.dev> <161176.patch.1986e432438e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161176#discussion_r812505117
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ libbsd ];
>  
> +  preBuild = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +    substituteInPlace Makefile --replace 'shell pkg-config' 'shell ${stdenv.hostPlatform.config}-pkg-config'
> +  '';
> +

```suggestion
  postPatch = ''
    substituteInPlace Makefile --replace "shell pkg-config" "shell $PKG_CONFIG"
  '';

```

the pkg-config setup hook adds the `$PKG_CONFIG` variable https://github.com/NixOS/nixpkgs/blob/244185c486428aecec8d9e5aa13d2ef6f6432935/pkgs/build-support/pkg-config-wrapper/setup-hook.sh#L26

when not cross-compiling its `pkg-config` when cross-compiling its `aarch64-unknown-linux-gnu-pkg-config`
