From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Wed, 16 Aug 2023 11:44:14 +0000
Message-ID: <249211.rc1295770883@nixpkgs.nixlore.dev>
In-Reply-To: <249211.rc1295760098@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev> <249211.rc1295760098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#discussion_r1295770883
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -53,6 +110,57 @@ in
> [...]
> +              echo "Tried for 30 seconds, giving up..."
> +              exit 1
> +            fi
> +
> +            if ! kill -0 "$MAINPID"; then
> +              echo "Main server died, giving up..."
> +              exit 1
> +            fi

No, from [systemd.service](https://www.freedesktop.org/software/systemd/man/systemd.service.html):
> Note that if any of the commands specified in ExecStartPre=, ExecStart=, or ExecStartPost= fail (and are not prefixed with "-", see above) or time out before the service is fully up, execution continues with commands specified in ExecStopPost=, the commands in ExecStop= are skipped.
