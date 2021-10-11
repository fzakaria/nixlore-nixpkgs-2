From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ausweisapp: init module with firewall option
Date: Mon, 11 Oct 2021 15:34:49 +0000
Message-ID: <136726.rc726225806@nixpkgs.nixlore.dev>
In-Reply-To: <136726.patch.b20df24e2c3a@nixpkgs.nixlore.dev>
References: <136726@nixpkgs.nixlore.dev> <136726.patch.b20df24e2c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136726#discussion_r726225806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ausweisapp.nix b/nixos/modules/programs/ausweisapp.nix
> @@ -0,0 +1,32 @@
> [...]
> +    enable = mkOption {
> +      description = ''
> +        Whether to enable AusweisApp2.
> +      '';
> +      default = false;
> +      type = lib.types.bool;
> +    };
> +    withSaC = mkOption {

Should probably be `openFirewall` since `withSaC` somewhat shadows what it actually does.
