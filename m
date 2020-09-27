From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Sun, 27 Sep 2020 07:13:18 +0000
Message-ID: <98917.rc495539228@nixpkgs.nixlore.dev>
In-Reply-To: <98917.rc495538373@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.rc495538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r495539228
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -0,0 +1,70 @@
> [...]
> +    };
> +  };
> +
> +  ##### implementation
> +  config = mkIf cfg.enable {
> +    environment.etc."klipper.cfg".text = lib.toINI { mkKeyValue = ":"; } cfg.extraConfig;
> +
> +    users.users = optionalAttrs (cfg.user == "klipper") {

It was an accident since I used octoprint's service as a start point.

Klipper should run as root, and so I removed this potion of the config altogether.
