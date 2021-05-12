From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Wed, 12 May 2021 12:53:14 +0000
Message-ID: <122705.rc631012706@nixpkgs.nixlore.dev>
In-Reply-To: <122705.rc631001046@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev> <122705.rc631001046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#discussion_r631012706
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/taffybar/default.nix b/pkgs/applications/window-managers/taffybar/default.nix
> @@ -15,5 +15,13 @@ in stdenv.mkDerivation {
> [...]
>    '';
>  
> -  inherit (haskellPackages.taffybar) meta;
> +  # For hacking purposes
> +  passthru.env = taffybarEnv;
> +
> +  meta = taffybar.meta // {
> +    maintainers = with lib.maintainers; [ rvl ];

Aha right, simple, fixed now.
