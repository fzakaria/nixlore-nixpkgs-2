From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 12:10:06 +0000
Message-ID: <227401.rc1176420817@nixpkgs.nixlore.dev>
In-Reply-To: <227401.rc1176357474@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.rc1176357474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176420817
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -215,6 +214,39 @@ in {
> [...]
> +            TLS certificates are obtained by modules called "certificate
> +            loaders". Currently only the file loader is supported which reads
> +            certificates from files specifying the options `keyPaths` and
> +            `certPaths`.
> +          '';
> +        };
> +
> +        keyPaths = mkOption {

I don't know of any explicitly using this style, but I also don't know any module doing it the proposed way I think.
All modules I think of have a 1:1 mapping of Domain / instance / … to Certificates. But since maddy doesn't do that, we sadly can't do the same.
