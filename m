From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: Add secrets support
Date: Sun, 24 Oct 2021 09:42:32 +0000
Message-ID: <128192.rc735092151@nixpkgs.nixlore.dev>
In-Reply-To: <128192.rc684779937@nixpkgs.nixlore.dev>
References: <128192@nixpkgs.nixlore.dev> <128192.rc684779937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128192#discussion_r735092151
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -282,16 +295,25 @@ in
> [...]
>          Type = "forking";
>          PIDFile = pidFile;
>          KillMode = "process";
> +        RuntimeDirectory = "keepalived";
> +        ExecStartPre = lib.optional (cfg.secretFile != null)
> +        (pkgs.writeShellScript "pre-start" ''
> +          umask 077
> +          export $(xargs < ${cfg.secretFile})

Can you please elaborate on that? Using the secret file as `EnvironmentFile` in the systemd unit doesn't help because keepalived has not builtin feature to handle the vars in the config file.
