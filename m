From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Overhaul for structured settings
Date: Fri, 06 Jan 2023 14:20:02 +0000
Message-ID: <208299.rc1063471116@nixpkgs.nixlore.dev>
In-Reply-To: <208299.patch.236d90fde0b3@nixpkgs.nixlore.dev>
References: <208299@nixpkgs.nixlore.dev> <208299.patch.236d90fde0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208299#discussion_r1063471116
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -75,9 +153,22 @@ let
>          };
>  
>          acl = mkOption {
> -          type = types.nullOr types.lines;
> +          type = with types; nullOr (oneOf [ lines (listOf (submodule aclOpts)) ]);

What are the opinions on entirely deprecating support for plaintext ACLs? Since their definition is very straight forward (lines of three, space or tab separated, values) I am confident that `aclOpts` does not impose any limits over the big string.

We could add a warning for everyone passing strings and remove that in time for 23.05.
