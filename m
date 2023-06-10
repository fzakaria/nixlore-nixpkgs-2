From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wyoming-piper: init at 0.0.3, wyoming-faster-whisper: init at 0.0.3
Date: Sat, 10 Jun 2023 05:01:52 +0000
Message-ID: <236875.rc1225101072@nixpkgs.nixlore.dev>
In-Reply-To: <236875.patch.7f17f8da9fc7@nixpkgs.nixlore.dev>
References: <236875@nixpkgs.nixlore.dev> <236875.patch.7f17f8da9fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236875#discussion_r1225101072
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/piper.nix b/nixos/modules/services/audio/wyoming/piper.nix
> @@ -0,0 +1,172 @@
> [...]
> +              example = "tcp://0.0.0.0:10200";
> +              description = mdDoc ''
> +                URI to bind the wyoming server to.
> +              '';
> +            };
> +
> +            speaker = mkOption {
> +              type = ints.positive;

Should be the following as 0 is valid.
```suggestion
              type = ints.unsigned;
```
