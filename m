From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munge: fix cross compilation
Date: Sun, 12 Jun 2022 03:31:44 +0000
Message-ID: <177294.rc895093983@nixpkgs.nixlore.dev>
In-Reply-To: <177294.rc895047277@nixpkgs.nixlore.dev>
References: <177294@nixpkgs.nixlore.dev> <177294.rc895047277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177294#discussion_r895093983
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

DId a bit of research and found that most distributions set those to no, definitely a safer choice.
