From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: restart sshguard when services/backend changes
Date: Fri, 23 Apr 2021 20:14:08 +0000
Message-ID: <120324.rc619472321@nixpkgs.nixlore.dev>
In-Reply-To: <120324.rc619238418@nixpkgs.nixlore.dev>
References: <120324@nixpkgs.nixlore.dev> <120324.rc619238418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120324#discussion_r619472321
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

@symphorien it looks like there is a bug in the `nagios` module that @pennae has found:

https://github.com/NixOS/nixpkgs/blob/6e4f8b06f5e396df212474f497ba77d5157a6ef2/nixos/modules/services/monitoring/nagios.nix#L204

Are you able to fix that up when you get a chance?
