From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Mon, 01 May 2023 16:52:25 +0000
Message-ID: <227401.rc1181715594@nixpkgs.nixlore.dev>
In-Reply-To: <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1181715594
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -215,6 +214,65 @@ in {
> [...]
> +              keyPath = mkOption {
> +                type = with types; nullOr path;
> +                example = "/etc/ssl/mx1.example.org.key";
> +                default = null;
> +                description = lib.mdDoc ''
> +                  Path to the private key used for TLS.
> +                '';
> +              };

Why allow null here? If any attrset of this kind exists in the list, it requires both options to be set. I think it'd be best to represent this in the options instead of adding assertions on top.

```suggestion
                type = types.path;
                example = "/etc/ssl/mx1.example.org.key";
                description = lib.mdDoc ''
                  Path to the private key used for TLS.
                '';
              };
```
