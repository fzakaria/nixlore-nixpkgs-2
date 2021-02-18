From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripgrep: Add installCheckPhase
Date: Thu, 18 Feb 2021 19:01:40 +0000
Message-ID: <113621.rc578673818@nixpkgs.nixlore.dev>
In-Reply-To: <113621.patch.8e6c5f1951f2@nixpkgs.nixlore.dev>
References: <113621@nixpkgs.nixlore.dev> <113621.patch.8e6c5f1951f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113621#discussion_r578673818
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -37,6 +37,14 @@ rustPlatform.buildRustPackage rec {
>      installShellCompletion --zsh complete/_rg
>    '';
>  
> +  doInstallCheck = true;
> +  installCheckPhase = ''

Maybe for a future PR, but I guess it'd also be nice to check `rg` with `-P`, since PCRE2 is linked externally (to detect any regressions related to that dependency).
