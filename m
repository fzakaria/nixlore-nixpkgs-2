From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 11:05:31 +0000
Message-ID: <227401.rc1176357474@nixpkgs.nixlore.dev>
In-Reply-To: <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176357474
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

Why don't we go with a sub module in the style of `services.madd.tls.certificates = [{ key = "/var/lib/ssl/mydomain.key"; cert = "/var/lib/ssl/mydomain.cert"; }]`here?

I don't exactly know how / if list ordering is handles / preserved when merging multiple definitions, but I think having two lists whose values are only used linked with each other, is more fragile and less intuitive compared to `listOf submodule`.
