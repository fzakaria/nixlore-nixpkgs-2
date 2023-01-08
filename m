From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypy{27,38,39}: refactor derivation
Date: Sun, 08 Jan 2023 18:41:22 +0000
Message-ID: <209675.rc1064185699@nixpkgs.nixlore.dev>
In-Reply-To: <209675.rc1064182112@nixpkgs.nixlore.dev>
References: <209675@nixpkgs.nixlore.dev> <209675.rc1064182112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209675#discussion_r1064185699
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
> @@ -96,14 +92,43 @@ in with passthru; stdenv.mkDerivation rec {
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,include,lib,${executable}-c}
> +
> +    cp -R {include,lib_pypy,lib-python,${executable}-c} $out/${executable}-c
> +    cp lib${executable}-c${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/
> +    ln -s $out/${executable}-c/${executable}-c $out/bin/${executable}
> +    ${lib.optionalString isPy39OrNewer "ln -s $out/bin/${executable}-c $out/bin/pypy3"}

Yeah, you're right. And this is probably broken in all archs.
