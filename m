From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 22 Jul 2022 16:13:27 +0000
Message-ID: <169116.rc927806025@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc927470742@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc927470742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r927806025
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

On top of the fact that I and many others strongly disagree with that on account of `with` introducing dynamic scoping that requires logical analysis instead of simpler lexical analysis to understand, this is also not a matter of substance to this PR as the line being commented on is a pre-existing one.
