From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Wed, 22 Jul 2020 22:25:55 +0000
Message-ID: <93450.rc459118540@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r459118540
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -206,83 +257,129 @@ in {
> [...]
>          description = ''
>            A specific interface to bind to.
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;  # On by default for retro-compatibility with existing behavior

Hmm... we may want to check on this. I can't recall the details. I think we're supposed to have all ports closed unless explicitly allowed by the sysadmin. **If** so an entry in the release notes would suffice here.
