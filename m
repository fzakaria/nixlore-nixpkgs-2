From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wyoming-piper: init at 0.0.3, wyoming-faster-whisper: init at 0.0.3
Date: Sat, 10 Jun 2023 05:31:02 +0000
Message-ID: <236875.rc1225116053@nixpkgs.nixlore.dev>
In-Reply-To: <236875.patch.7f17f8da9fc7@nixpkgs.nixlore.dev>
References: <236875@nixpkgs.nixlore.dev> <236875.patch.7f17f8da9fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236875#discussion_r1225116053
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/piper.nix b/nixos/modules/services/audio/wyoming/piper.nix
> @@ -0,0 +1,172 @@
> [...]
> +          DynamicUser = true;
> +          User = "wyoming-piper";
> +          StateDirectory = "wyoming/piper";
> +          # https://github.com/home-assistant/addons/blob/master/piper/rootfs/etc/s6-overlay/s6-rc.d/piper/run
> +          ExecStart = ''
> +            ${cfg.package}/bin/wyoming-piper \
> +              --data-dir $STATE_DIRECTORY \
> +              --download-dir $STATE_DIRECTORY \

Missing `--uri ${options.uri}` otherwise service activation fails with `error: the following arguments are required: --uri`
