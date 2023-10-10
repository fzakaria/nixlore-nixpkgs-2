From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 10 Oct 2023 15:50:03 +0000
Message-ID: <255547.rc1352826114@nixpkgs.nixlore.dev>
In-Reply-To: <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1352826114
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -18,6 +104,28 @@ let
> [...]
> +        # This option is experimental and subject to breaking changes without notice.
> +        visible = false;
> +
> +        description = lib.mdDoc ''
> +          PAM rules for this service.
> +
> +          ::: {.warning}
> +          This option and its suboptions are experimental and subject to breaking changes without notice.

I think it would be good to also include this in all of the sub options. We could have this warning in a `let in` to reuse it for all of the descriptions.
