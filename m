From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable sandbox mode
Date: Sun, 11 Apr 2021 21:35:05 +0000
Message-ID: <118961.rc611249076@nixpkgs.nixlore.dev>
In-Reply-To: <118961.rc611202967@nixpkgs.nixlore.dev>
References: <118961@nixpkgs.nixlore.dev> <118961.rc611202967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118961#discussion_r611249076
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -295,6 +295,32 @@ in
> [...]
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        PrivateMounts = true;
> +        # System Call Filtering
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @privileged @raw-io @reboot @resources @setuid @swap";

You can also run redis with strace from commandline without systemd. Systemd kills strace because `SystemCallFilter` disables `@debug`, which includes ptrace(2) as used by strace. Maybe `serviceConfig.LimitNOFILE = 680032;` in the systemd service could be set to shut up the message?
