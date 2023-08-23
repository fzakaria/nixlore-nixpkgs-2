From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 09:05:09 +0000
Message-ID: <249502.rc1302716614@nixpkgs.nixlore.dev>
In-Reply-To: <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1302716614
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -57,13 +164,9 @@ in
> [...]
> -            description = ''
> -              The duration for which the bucket will retain data (0 is infinite).
> -              Accepted units are `ns` (nanoseconds), `us` or `µs` (microseconds), `ms` (milliseconds),
> -              `s` (seconds), `m` (minutes), `h` (hours), `d` (days) and `w` (weeks).
> -            '';
> +            type = types.ints.unsigned;
> +            default = 0;
> +            description = "The duration in seconds for which the bucket will retain data (0 is infinite).";

Actually we should add `lib.mdDoc` to all these descriptions.
