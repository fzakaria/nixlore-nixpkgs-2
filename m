From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Sun, 05 Sep 2021 13:49:07 +0000
Message-ID: <136777.rc702428063@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.1b74469cd087@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.1b74469cd087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r702428063
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -8,12 +8,9 @@ let
>  
>    cacertPackage = pkgs.cacert.override {
>      blacklist = cfg.caCertificateBlacklist;
> +    extraCertificates = cfg.certificateFiles ++ cfg.certificates;

So this means we will require the full NSS source on every single machine that sets  a custom certificate? How much is it these days?
