From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: restart sshguard when services/backend changes
Date: Fri, 23 Apr 2021 14:00:11 +0000
Message-ID: <120324.rc619243919@nixpkgs.nixlore.dev>
In-Reply-To: <120324.rc619238418@nixpkgs.nixlore.dev>
References: <120324@nixpkgs.nixlore.dev> <120324.rc619238418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120324#discussion_r619243919
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
> @@ -146,6 +148,7 @@ in {
>            ] ++ (map (name: "-w ${escapeShellArg name}") cfg.whitelist));
>          in "${pkgs.sshguard}/bin/sshguard ${args}";
>          Restart = "always";
> +        X-ReloadIfChanged = configFile;

only just started in the nix world, so i'm probably missing a lot. pretty sure we'd need some kind of reload/restart when the config has changed, though the way fail2ban does it seems a lot better than this here. would it be acceptable to just do the same in sshguard?

clarification: the X-ReloadIfChanged was taken from nagios. reloadIfChanged is a bit of a hack here, restartTriggers should do what i wanted here without misusing reloadIfChanged
