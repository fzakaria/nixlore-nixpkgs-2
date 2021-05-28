From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Fri, 28 May 2021 14:33:54 +0000
Message-ID: <89178.rc641598523@nixpkgs.nixlore.dev>
In-Reply-To: <89178.rc637531384@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.rc637531384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r641598523
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -466,22 +466,18 @@ in
> [...]
> -        type = types.str;
> -        default = "";
> -        description = "SSL key to use.";
> +      tlsChainFiles = mkOption {
> +        type = types.nullOr (types.listOf types.str);
> +        default = null;
> +        description = "List of one or more PEM files, each holding one or more private keys directly followed by a corresponding certificate chain.
> +        Each key must appear immediately before the corresponding certificate, optionally followed by additional issuer certificates that complete the certificate chain for that key.";

Apologies, @dotlambda. I was in the middle of writing this out and got waylaid:

The Postfix docs explicitly recommend against splitting up the key and certificate chain for reasons of update atomicity; how about the following?

```
[ "/var/lib/acme/example.com/full.pem" "/var/lib/acme/example.org/full.pem" ]
```

Additionally, the description feels like it's repeating itself a bit, but I'm not sure how to better put it right now.
