From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Fri, 29 Jul 2022 17:36:40 +0000
Message-ID: <182577.rc933486849@nixpkgs.nixlore.dev>
In-Reply-To: <182577.rc930688889@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev> <182577.rc930688889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r933486849
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-coredump-disabled.nix b/nixos/tests/systemd-coredump-disabled.nix
> @@ -0,0 +1,19 @@
> [...]
> +    systemd.coredump.enable = false;
> +    systemd.package = pkgs.systemd.override {
> +      withCoredump = false;
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")

The `switch-to-configuration test` operation never finishes. I have the intermediate work here: https://github.com/NixOS/nixpkgs/compare/master...squalus:nixpkgs:coredump-specialisation?expand=1

If I type the `switch-to-configuration test` command manually in the qemu vm, it works fine. But it hangs forever when invoked by the test script.

```
machine: must succeed: /run/current-system/specialisation/disabled/bin/switch-to-configuration test
machine # [    9.303393] nixos[912]: switching to system configuration /nix/store/y5hllpqa87mi4pjnx83lidwgm8kaj1pk-nixos-system-machine-22.11pre-git
machine # stopping the following units: audit.service, backdoor.service, logrotate-checkconf.service, mount-pstore.service, network-local-commands.service, network-setup.service, nscd.service, resolvconf.service, systemd-coredump.socket, systemd-modules-load.service, systemd-sysctl.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, systemd-update-done.service
machine # [    9.328545] systemd[1]: Stopping Kernel Auditing...
machine # [    9.337855] systemd[1]: Stopping backdoor.service...
machine # [    9.342305] systemd[1]: Stopped target Local File Systems.
machine # [    9.347503] gs5qwm35p5xdnwgm9v5k6zmlrg6gwg41-audit-stop[929]: No rules
machine # [    9.354716] gs5qwm35p5xdnwgm9v5k6zmlrg6gwg41-audit-stop[932]: enabled 0
machine # [    9.357227] gs5qwm35p5xdnwgm9v5k6zmlrg6gwg41-audit-stop[932]: failure 1
machine # [    9.359783] gs5qwm35p5xdnwgm9v5k6zmlrg6gwg41-audit-stop[932]: pid 0
machine # [    9.362970] gs5qwm35p5xdnwgm9v5k6zmlrg6gwg41-audit-stop[932]: rate_limit 0
machine # [    9.364078] gs5qwm35p5xdnwgm9v5k6zmlrg6gwg41-audit-stop[932]: backlog_limit 64
machine # [    9.365135] gs5qwm35p5xdnwgm9v5k6zmlrg6gwg41-audit-stop[932]: lost 0
machine # [    9.366064] gs5qwm35p5xdnwgm9v5k6zmlrg6gwg41-audit-stop[932]: backlog 0
machine # [    9.367003] gs5qwm35p5xdnwgm9v5k6zmlrg6gwg41-audit-stop[932]: backlog_wait_time 60000
machine # [    9.368215] systemd[1]: audit.service: Deactivated successfully.
machine # [    9.369132] systemd[1]: Stopped Kernel Auditing.
machine # [    9.369992] systemd[1]: backdoor.service: Deactivated successfully.
machine # [    9.370990] systemd[1]: Stopped backdoor.service.
```
