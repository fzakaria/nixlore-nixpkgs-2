From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chicken: fix cross-compilation
Date: Sun, 21 Nov 2021 16:09:43 +0000
Message-ID: <145194.rc753821447@nixpkgs.nixlore.dev>
In-Reply-To: <145194.rc746062321@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev> <145194.rc746062321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194#discussion_r753821447
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
> @@ -19,43 +19,45 @@ stdenv.mkDerivation rec {
> [...]
> -    "PLATFORM=${platform}" "PREFIX=$(out)"
> -  ] ++ (lib.optionals stdenv.isDarwin [
> -    "XCODE_TOOL_PATH=${darwin.binutils.bintools}/bin"
> +    "PLATFORM=${platform}"
> +    "PREFIX=$(out)"
> +    "HOSTSYSTEM=${hostPlatform.config}"
> +    "TARGETSYSTEM=${targetPlatform.config}"
> +    "LIBRARIAN=$(HOSTSYSTEM)-gcc-ar"

yes
