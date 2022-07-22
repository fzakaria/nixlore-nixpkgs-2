From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 22 Jul 2022 09:56:32 +0000
Message-ID: <169116.rc927494698@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc927470742@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc927470742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r927494698
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -422,15 +398,8 @@ in
> [...]
> -            stopIfChanged = false;
> -            path = [ cfgc.package pkgs.gawk ];
> -            environment.LD_LIBRARY_PATH = nssModulesPath;
> -
> -            restartTriggers = optionals (!cfg.startWhenNeeded) [
> -              config.environment.etc."ssh/sshd_config".source
> -            ];
> +            path = [ cfgc.package pkgs.gawk pkgs.coreutils ];

I'd rather avoid `with` whenever reasonable. Even in simple examples like this.
