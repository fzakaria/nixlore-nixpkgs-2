From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-smartctl-exporter: init at unstable-2020-11-14
Date: Wed, 24 Nov 2021 13:33:48 +0000
Message-ID: <147056.rc756080363@nixpkgs.nixlore.dev>
In-Reply-To: <147056.patch.02316a456542@nixpkgs.nixlore.dev>
References: <147056@nixpkgs.nixlore.dev> <147056.patch.02316a456542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147056#discussion_r756080363
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -1015,6 +1015,25 @@ let
> [...]
> +      exporterTest = ''
> +        wait_for_unit("prometheus-smartctl-exporter.service")
> +        wait_for_open_port("9633")
> +        wait_until_succeeds(
> +          "curl -sSf 'localhost:9633/metrics'"
> +        )
> +        wait_until_succeeds(
> +            'journalctl -eu prometheus-smartctl-exporter.service -o cat | grep "/dev/vda: Unable to detect device type"'

Isn't there a way to write a more positive test? I will no insist but there are some docs on how to simulate various SMART values for disks: https://blog.christophersmart.com/2019/12/18/kvm-guests-with-emulated-ssd-and-nvme-drives/

Can and probably pass that as additional arguments to QEMU.
