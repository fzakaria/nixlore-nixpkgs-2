From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Wed, 04 Oct 2023 00:03:08 +0000
Message-ID: <257525.rc1344892546@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1342946401@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1342946401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1344892546
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,58 @@
> [...]
> +      default = false;
> +      description = mdDoc "Whether to open ports in the firewall for the server.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable (mkMerge [
> +    {
> +      systemd.services."tangd@" = {

I actually thought about this, also because it is easier to maintain, but is it common in nixpkgs to use pre-made unit files? Anyway we might rebase on another PR for the tang module!
