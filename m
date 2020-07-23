From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Thu, 23 Jul 2020 06:39:40 +0000
Message-ID: <93450.rc459241923@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc459118540@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc459118540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r459241923
X-GitHub-Login: ardumont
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

Yes, i recall a discussion (github issue) about services should stop opening firewall themselves... (let me search for it... found a rule in a doc instead [1])

I specifically left it open here because it was the existing behavior i did not want to break (thus the comment so reviewer know my intent). If "breaking the existing behavior" is acceptable with an update in the release note though (i don't really know what that is yet ;) then i'll adapt accordingly.

[1] https://nixos.org/nixpkgs/manual/#reviewing-contributions-new-modules (it's for a new module though ¯\_(ツ)_/¯)

Thanks again
