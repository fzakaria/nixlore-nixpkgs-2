From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Tue, 03 Jan 2023 19:18:44 +0000
Message-ID: <206742.rc1060884079@nixpkgs.nixlore.dev>
In-Reply-To: <206742.rc1056711976@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.rc1056711976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1060884079
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -200,6 +202,12 @@ then abort ("mkDerivation was called with unsupported hardening flags: " + lib.g
>  else let
>    doCheck = doCheck';
>    doInstallCheck = doInstallCheck';
> +  buildInputs' = buildInputs ++ (lib.optionals doCheck checkInputs) ++ (lib.optionals doInstallCheck installCheckInputs);

done
