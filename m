From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: fix start with latest systemd
Date: Wed, 11 Oct 2023 10:52:46 +0000
Message-ID: <259056.rc1354706512@nixpkgs.nixlore.dev>
In-Reply-To: <259056.rc1354410341@nixpkgs.nixlore.dev>
References: <259056@nixpkgs.nixlore.dev> <259056.rc1354410341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259056#discussion_r1354706512
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -2,65 +2,88 @@ import ./make-test-python.nix ({ lib, ... }: {
> [...]
> +            ensurePermissions = { "DATABASE \"paperless\"" = "ALL PRIVILEGES"; };
> +          }
> +        ];
> +      };
> +      services.paperless.extraConfig = {
> +        PAPERLESS_DBHOST = "/run/postgresql";
> +      };
> +    };

Note that nix.dev is an opinionated guide; there is no broader consensus on `rec` that I'm aware of. What I believe everyone can agree with though is that `rec` can be confusing when used in expressions that can be overridden such as mkDerivation but, while an alternative exists, it has performance drawbacks, so even there isn't a clear-cut reason to avoid rec. This isn't the case here however.

I personally think a rec is easier to read in many cases but I'm not totally against patterns like this; it just stood out as a bit weird to me.
