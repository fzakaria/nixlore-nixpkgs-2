From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/asf: fix home directory permissions, for real
Date: Fri, 03 Jun 2022 17:08:47 +0000
Message-ID: <176133.rc889171318@nixpkgs.nixlore.dev>
In-Reply-To: <176133.patch.0df7cba1b0ad@nixpkgs.nixlore.dev>
References: <176133@nixpkgs.nixlore.dev> <176133.patch.0df7cba1b0ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176133#discussion_r889171318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -174,13 +173,17 @@ in
>          wantedBy = [ "multi-user.target" ];
>  
>          serviceConfig = mkMerge [
> -          (mkIf (cfg.dataDir == "/var/lib/asf") { StateDirectory = "asf"; })
> +          (mkIf (cfg.dataDir == "/var/lib/asf") {
> +            StateDirectory = "asf";
> +            StateDirectoryMode = "700";

I am not sure if this should be 700 or 750 but I am really sure that the last bit must be a 0.
