From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 07 Dec 2023 00:04:10 +0000
Message-ID: <243169.rc1418143240@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1417187260@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1417187260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1418143240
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

Makes sense, I just confused myself seeing the `mkBefore`. Maybe you could add a comment there below the existing one, that describes the intention rather than the priority details? I don't think it's trivial to figure out at a first glance.
