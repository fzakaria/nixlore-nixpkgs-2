From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Misc static fixes
Date: Sun, 24 Apr 2022 21:06:59 +0000
Message-ID: <170115.rc857179305@nixpkgs.nixlore.dev>
In-Reply-To: <170115.rc857177382@nixpkgs.nixlore.dev>
References: <170115@nixpkgs.nixlore.dev> <170115.rc857177382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170115#discussion_r857179305
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
> @@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    buildInputs = [ check pam ];
> +  ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null}= [ "-laudit" ];

no. I copy pasted it from elsewhere.
