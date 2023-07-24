From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 19:51:10 +0000
Message-ID: <244941.rc1272685830@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272685830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> -              type = types.str;
> -              default = "/etc/ssl/certs/ca-certificates.crt";
> -              example = "server-cert.pem,root.pem";
> -              description = lib.mdDoc ''
> -                Root CA for LDAP TLS in PEM format.
> -              '';
> -            };
> +          dhParamPath = mkOption {

I would rather remove those tls and dhparam options than some of those others. Normally you would run it behind nginx anyway
