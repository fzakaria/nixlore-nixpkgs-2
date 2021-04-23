From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: restart sshguard when services/backend changes
Date: Fri, 23 Apr 2021 13:53:13 +0000
Message-ID: <120324.rc619238418@nixpkgs.nixlore.dev>
In-Reply-To: <120324.patch.265d31bcbd65@nixpkgs.nixlore.dev>
References: <120324@nixpkgs.nixlore.dev> <120324.patch.265d31bcbd65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120324#discussion_r619238418
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
> @@ -146,6 +148,7 @@ in {
>            ] ++ (map (name: "-w ${escapeShellArg name}") cfg.whitelist));
>          in "${pkgs.sshguard}/bin/sshguard ${args}";
>          Restart = "always";
> +        X-ReloadIfChanged = configFile;

This isn't valid:

https://github.com/NixOS/nixpkgs/blob/638936f65785aaebfb96990604b984d0eb0bfedd/nixos/modules/system/activation/switch-to-configuration.pl#L221-L224

You're supposed to use `systemd.services.<name>.reloadIfChanged` instead of directly using `X-ReloadIfChanged`.

... but do you want this? Do you understand the implications of `reloadIfChanged`?
