From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munge: fix cross compilation
Date: Sun, 12 Jun 2022 03:34:03 +0000
Message-ID: <177294.rc895094193@nixpkgs.nixlore.dev>
In-Reply-To: <177294.rc895047277@nixpkgs.nixlore.dev>
References: <177294@nixpkgs.nixlore.dev> <177294.rc895047277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177294#discussion_r895094193
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/munge/default.nix b/pkgs/tools/security/munge/default.nix
> @@ -21,8 +25,13 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [
>      "--localstatedir=/var"
> +    "--with-libgcrypt-prefix=${libgcrypt.dev}"
>    ];
>  
> +  # workaround for cross compilation: https://github.com/dun/munge/issues/103
> +  ac_cv_file__dev_spx = "yes";

And according to hydra logs: https://hydra.nixos.org/build/178454927/nixlog/1, these values are no at least on x86_64-linux.
