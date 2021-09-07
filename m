From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Tue, 07 Sep 2021 11:34:55 +0000
Message-ID: <136777.rc703430471@nixpkgs.nixlore.dev>
In-Reply-To: <136777.rc702428063@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.rc702428063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r703430471
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -8,12 +8,9 @@ let
>  
>    cacertPackage = pkgs.cacert.override {
>      blacklist = cfg.caCertificateBlacklist;
> +    extraCertificates = cfg.certificateFiles ++ cfg.certificates;

I did the simpler thing you suggested because that's less effort ;)
