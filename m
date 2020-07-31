From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: add useDane config option
Date: Fri, 31 Jul 2020 11:10:42 +0000
Message-ID: <94270.rc463550080@nixpkgs.nixlore.dev>
In-Reply-To: <94270.rc463402679@nixpkgs.nixlore.dev>
References: <94270@nixpkgs.nixlore.dev> <94270.rc463402679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94270#discussion_r463550080
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -508,6 +510,14 @@ in
>          '';
>        };
>  
> +      useDane = mkOption {

It looked like the intent of #90115 was to derive `smtp_tls_security_level` from the value of `tlsTrustedAuthorities` and/or `sslCert`, so I stuck with that.

Though I did just notice that since I developed this, #94270 has landed, which also alters the value of `smtp_tls_security_level` under different conditions ... so, cc @typetetris @petabyteboy
