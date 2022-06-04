From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/asf: fix home directory permissions, for real
Date: Sat, 04 Jun 2022 12:31:58 +0000
Message-ID: <176133.rc889525164@nixpkgs.nixlore.dev>
In-Reply-To: <176133.rc889171318@nixpkgs.nixlore.dev>
References: <176133@nixpkgs.nixlore.dev> <176133.rc889171318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176133#discussion_r889525164
X-GitHub-Login: mweinelt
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

the last octet even
