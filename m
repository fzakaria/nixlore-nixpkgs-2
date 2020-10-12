From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 01:31:49 +0000
Message-ID: <100120.rc502997203@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc502984530@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc502984530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r502997203
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/cpupower-gui.nix b/nixos/modules/services/desktops/cpupower-gui.nix
> @@ -0,0 +1,21 @@
> [...]
> +  options = {
> +    services.cpupower-gui = {
> +      enable = mkEnableOption "cpupower-gui";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.linuxPackages.cpupower-gui ];

I get `attribute 'linuxPackages' missing` with `config` instead of `pkgs`.
