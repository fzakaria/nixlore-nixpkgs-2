From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.66.0 -> 0.76.1
Date: Tue, 09 May 2023 09:04:33 +0000
Message-ID: <230746.rc1188350237@nixpkgs.nixlore.dev>
In-Reply-To: <230746.patch.c1519635ae36@nixpkgs.nixlore.dev>
References: <230746@nixpkgs.nixlore.dev> <230746.patch.c1519635ae36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230746#discussion_r1188350237
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/contrib.nix b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
> @@ -2,28 +2,33 @@
> [...]
> +  # there is a nested go.mod
> +  sourceRoot = "source/cmd/otelcontribcol";
>  
>    # CGO_ENABLED=0 required for mac - "error: 'TARGET_OS_MAC' is not defined, evaluates to 0"
>    # https://github.com/shirou/gopsutil/issues/976
>    CGO_ENABLED = if stdenv.isLinux then 1 else 0;
>  
> +  # journalctl is required for the journald receiver

is it that journalctl is required at build time, systemd headers are required at build time, or journalctl is required at runtime?

Just scanning over [`reciever/journaldreceiver`'s README](https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/main/receiver/journaldreceiver/README.md) it looks like a runtime dependency so this won't help here.

We can add to `propogatedBuildInputs` to ensure `journalctl` exists but unless it prevents opentelemetry-collector-contrib from working I'd much rather pick up `journalctl` from the PATH than bring in the whole of `systemdMinimal` (even if it is meant to be minimal, on systems that don't have systemd...)

or we can do a `withSystemd ? false` option people can turn true if they really want
