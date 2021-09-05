From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Sun, 05 Sep 2021 15:00:17 +0000
Message-ID: <136777.rc702436846@nixpkgs.nixlore.dev>
In-Reply-To: <136777.rc702428063@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.rc702428063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r702436846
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

We could probably change this to take the output of the cacert package and then filter/add to _that_ instead; then if you block a CA it has the same cost as adding a new one.
