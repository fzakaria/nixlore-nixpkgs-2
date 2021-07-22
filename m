From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptimed nixos/uptimed: switch to /var/lib/ and fix perms
Date: Thu, 22 Jul 2021 08:59:11 +0000
Message-ID: <131020.rc674619037@nixpkgs.nixlore.dev>
In-Reply-To: <131020.patch.bd8eeec9c0e8@nixpkgs.nixlore.dev>
References: <131020@nixpkgs.nixlore.dev> <131020.patch.bd8eeec9c0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131020#discussion_r674619037
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/uptimed.nix b/nixos/modules/services/system/uptimed.nix
> @@ -21,12 +21,21 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.uptimed ];
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${stateDir}' 0775 uptimed uptimed"

Since it's always in /var/lib, you could also set `StateDirectory = "uptimed"` in the service instead
