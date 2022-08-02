From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Tue, 02 Aug 2022 14:26:23 +0000
Message-ID: <184586.rc935665508@nixpkgs.nixlore.dev>
In-Reply-To: <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r935665508
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,368 @@
> [...]
> +                encryption = mkOption {
> +                  type = types.enum [ 0 1 2 ];
> +                  default = 1;
> +                  description = mdDoc ''
> +                    Encryption scheme:
> +                    0: No encryption
> +                    1: TLS
> +                    2: STARTTLS

might be more readable as a list if we can't use a more verbose type:
```suggestion
                    - `0`: No encryption
                    - `1`: TLS
                    - `2`: STARTTLS
```
