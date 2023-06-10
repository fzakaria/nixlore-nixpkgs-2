From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wyoming-piper: init at 0.0.3, wyoming-faster-whisper: init at 0.0.3
Date: Sat, 10 Jun 2023 05:04:14 +0000
Message-ID: <236875.rc1225102198@nixpkgs.nixlore.dev>
In-Reply-To: <236875.patch.7f17f8da9fc7@nixpkgs.nixlore.dev>
References: <236875@nixpkgs.nixlore.dev> <236875.patch.7f17f8da9fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236875#discussion_r1225102198
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/piper.nix b/nixos/modules/services/audio/wyoming/piper.nix
> @@ -0,0 +1,172 @@
> [...]
> +              --data-dir $STATE_DIRECTORY \
> +              --download-dir $STATE_DIRECTORY \
> +              --piper ${options.piper} \
> +              --voice ${options.voice} \
> +              --speaker ${options.speaker} \
> +              --length-scale ${options.lengthScale} \
> +              --noise-scale ${options.noiseScale} \
> +              --noise-w ${options.noiseWidth} ${options.extraArgs}

```suggestion
              --speaker ${builtins.toString options.speaker} \
              --length-scale ${builtins.toString options.lengthScale} \
              --noise-scale ${builtins.toString options.noiseScale} \
              --noise-w ${builtins.toString options.noiseWidth} ${options.extraArgs}
```
