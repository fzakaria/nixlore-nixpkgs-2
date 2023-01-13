From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Add gmediarender service
Date: Fri, 13 Jan 2023 11:37:30 +0000
Message-ID: <210469.rc1069299736@nixpkgs.nixlore.dev>
In-Reply-To: <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
References: <210469@nixpkgs.nixlore.dev> <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210469#discussion_r1069299736
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gmediarender.nix b/nixos/modules/services/audio/gmediarender.nix
> @@ -0,0 +1,103 @@
> [...]
> +          ExecStart =
> +            "${cfg.package}/bin/gmediarender " +
> +            optionalString (cfg.audioDevice != null) ("--gstout-audiodevice=${escapeShellArg cfg.audioDevice} ") +
> +            optionalString (cfg.audioSink != null) ("--gstout-audiosink=${escapeShellArg cfg.audioSink} ") +
> +            optionalString (cfg.friendlyName != null) ("--friendly-name=${escapeShellArg cfg.friendlyName} ") +
> +            optionalString (cfg.initialVolume != 0) ("--initial-volume=${toString cfg.initialVolume} ") +
> +            optionalString (cfg.port != null) ("--port=${toString cfg.port} ") +
> +            optionalString (cfg.uuid != null) ("--uuid=${cfg.uuid} ");

`Exec*` options are not shell scripts, so you can't use `escapeShellArg` there. you can use `utils.escapeSystemdExecArg` instead, or use an `script = "exec ..."` one level higher instead.
