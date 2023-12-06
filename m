From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 06 Dec 2023 12:14:58 +0000
Message-ID: <243169.rc1417187260@nixpkgs.nixlore.dev>
In-Reply-To: <243169.r1767350722@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.r1767350722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1417187260
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5.nix b/nixos/modules/security/krb5.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +      extraConfig = mkOption {
> +        type = lines;
> +        default = "";
> +        example = ''
> +          includedir /etc/krb5.conf.d
> +        '';
> +        description = mdDoc ''

Just a suggestion: I think it would be nice if the description had a note that specified that the contents of this setting will be put at the top of the file. Options named `extraConfig` tends to be put at the bottom in other modules.
