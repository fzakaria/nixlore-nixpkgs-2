From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: fix dynamic loader
Date: Tue, 06 Jun 2023 11:26:43 +0000
Message-ID: <236258.rc1219460134@nixpkgs.nixlore.dev>
In-Reply-To: <236258.patch.33c50b885b0e@nixpkgs.nixlore.dev>
References: <236258@nixpkgs.nixlore.dev> <236258.patch.33c50b885b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236258#discussion_r1219460134
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
> @@ -46,7 +46,7 @@ buildGoModule rec {
>  
>    installPhase = ''
>      make install
> -
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/browserpass

Wondering if autoPatchElfHook couldn't take care of that.
