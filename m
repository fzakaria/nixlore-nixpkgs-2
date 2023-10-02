From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 02 Oct 2023 17:06:11 +0000
Message-ID: <257525.rc1342946401@nixpkgs.nixlore.dev>
In-Reply-To: <257525.r1653146386@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.r1653146386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1342946401
X-GitHub-Login: ElvishJerricco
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

It looks like the `tang` package ships with unit files. Needs a touch of patching to get rid of `/usr/bin`, but wouldn't it be better to use those rather than duplicating them here?
