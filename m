From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kea: init
Date: Mon, 12 Jul 2021 00:43:44 +0000
Message-ID: <129980.rc667561832@nixpkgs.nixlore.dev>
In-Reply-To: <129980.rc667560408@nixpkgs.nixlore.dev>
References: <129980@nixpkgs.nixlore.dev> <129980.rc667560408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129980#discussion_r667561832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -0,0 +1,363 @@
> [...]
> +      ConfigurationDirectory = "kea";
> +      RuntimeDirectory = "kea";
> +      StateDirectory = "kea";
> +      UMask = "0077";
> +    };
> +  in mkIf cfg.enable (mkMerge [
> +  {
> +    environment.systemPackages = with pkgs; [ kea ];

Because `package` was a last minute refactor and I missed this one. :man_facepalming:
