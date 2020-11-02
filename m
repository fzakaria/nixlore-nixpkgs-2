From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] unbound refactor the unit & add systemd support
Date: Mon, 02 Nov 2020 09:11:58 +0000
Message-ID: <101218.rc515829961@nixpkgs.nixlore.dev>
In-Reply-To: <101218.patch.5903ea539513@nixpkgs.nixlore.dev>
References: <101218@nixpkgs.nixlore.dev> <101218.patch.5903ea539513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218#discussion_r515829961
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -86,6 +91,28 @@ in
>          description = "Use and update root trust anchor for DNSSEC validation.";
>        };
>  
> +      localControlSocketPath = mkOption {
> +        default = null;
> +        # FIXME: What is the proper type here so users can specify strings,

I'm fine with keeping the current `types.str` alone. `types.path` can be relative to the $pwd at evaluation time. While it's what you want to point to a file living in your source tree, I always find awkward using this type to point to a runtime path.
