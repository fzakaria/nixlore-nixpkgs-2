From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wyoming-piper: init at 0.0.3, wyoming-faster-whisper: init at 0.0.3
Date: Sat, 10 Jun 2023 04:42:18 +0000
Message-ID: <236875.rc1225091077@nixpkgs.nixlore.dev>
In-Reply-To: <236875.patch.f213f33f1565@nixpkgs.nixlore.dev>
References: <236875@nixpkgs.nixlore.dev> <236875.patch.f213f33f1565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236875#discussion_r1225091077
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/faster-whisper.nix b/nixos/modules/services/audio/wyoming/faster-whisper.nix
> @@ -0,0 +1,162 @@
> [...]
> +          # https://github.com/home-assistant/addons/blob/master/whisper/rootfs/etc/s6-overlay/s6-rc.d/whisper/run
> +          ExecStart = ''
> +            ${cfg.package}/bin/wyoming-faster-whisper \
> +              --data-dir $STATE_DIRECTORY \
> +              --download-dir $STATE_DIRECTORY \
> +              --model ${options.model} \
> +              --language ${options.language} \
> +              --beam-size ${options.beamSize} ${options.extraArgs}

The `options.beamSize` is not defined either.
Also:
```suggestion
              --beam-size ${builtins.toString options.beamSize} ${options.extraArgs}
```
