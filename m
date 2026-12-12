From: "shunueda" <shunueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cups-brother-mfcl2800dw, dwarfs, proton-pass: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:02:14 +0000
Message-ID: <601565.rc4901115251@nixpkgs.nixlore.dev>
In-Reply-To: <601565.patch.4d460a9a7a24@nixpkgs.nixlore.dev>
References: <601565@nixpkgs.nixlore.dev> <601565.patch.4d460a9a7a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601565#discussion_r4901115251
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/darwin.nix b/pkgs/by-name/pr/proton-pass/darwin.nix
> @@ -17,8 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    src = passthru.sources.${stdenv.hostPlatform.system};
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
>    nativeBuildInputs = [ undmg ];
>  
> +  buildInputs = [ bashNonInteractive ]; # Shebang of uninstall.sh

Could you explain to me what this means / what it solves?
