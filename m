From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20211223.2.37be4c3 -> 20220503.1550.0f35faa
Date: Tue, 24 May 2022 15:43:29 +0000
Message-ID: <174275.rc880678383@nixpkgs.nixlore.dev>
In-Reply-To: <174275.patch.1711b3068717@nixpkgs.nixlore.dev>
References: <174275@nixpkgs.nixlore.dev> <174275.patch.1711b3068717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174275#discussion_r880678383
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -58,16 +58,22 @@ let
> [...]
> +        rev = version;
> +        sha256 = "sha256-6t+3b7pvvwi+VD05vxtujabEJmWmJTAeyD/Dapav10Y=";
> +      };
>  
>        patches = old.patches ++ (map (x: patch-src + x) (readLinesToList ./config/pjsip_patches));
> +
> +      configureFlags = (readLinesToList ./config/pjsip_args_common)
> +        ++ lib.optionals stdenv.isLinux (readLinesToList ./config/pjsip_args_linux);

Why use separated files for these flags, they don't seem particularly length.
