From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 06 Dec 2023 15:17:21 +0000
Message-ID: <243169.rc1417493852@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1417187260@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1417187260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1417493852
X-GitHub-Login: dblsaiko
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

It should not put it at the top of the file, unless I've used mkOrder wrong. Just setting `extraConfig = "blah";` should put it at the bottom of the file, unless you use mkBefore. I'd have to check though.
