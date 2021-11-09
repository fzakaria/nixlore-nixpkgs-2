From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chicken: fix cross-compilation
Date: Tue, 09 Nov 2021 21:31:21 +0000
Message-ID: <145194.rc746062321@nixpkgs.nixlore.dev>
In-Reply-To: <145194.patch.ee28fba41dad@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev> <145194.patch.ee28fba41dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194#discussion_r746062321
X-GitHub-Login: Mindavi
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

Does this work without the `-gcc` part?
