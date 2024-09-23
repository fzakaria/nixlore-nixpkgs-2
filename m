From: "howyay" <howyay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Mon, 23 Sep 2024 07:16:38 +0000
Message-ID: <180175.c2367400297@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2367400297
X-GitHub-Login: howyay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noted that `tailscaled.service` is restarted before `NetworkManager.service` and `NetworkManager-wait-online.service`.
> 
> ```
> restarting the following units: home-manager-inme.service, home-manager-root.service, nix-daemon.service, polkit.service, systemd-journald.service, tailscaled.service
> starting the following units: NetworkManager-wait-online.service, NetworkManager.service, audit.service, bluetooth.service, kmod-static-nodes.service, logrotate-checkconf.service, mount-pstore.service, network-local-commands.service, network-setup.service, persist-\x27-nix-persist-etc-machine\x2did\x27.service, persist-\x27-nix-persist-home-inme-.bash_history\x27.service, persist-\x27-nix-persist-home-inme-.gitconfig\x27.service, persist-\x27-nix-persist-home-inme-.repo_.gitconfig.json\x27.service, power-profiles-daemon.service, resolvconf.service, rtkit-daemon.service, systemd-hostnamed.service, systemd-modules-load.service, systemd-oomd.socket, systemd-sysctl.service, systemd-timesyncd.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-update-done.service, systemd-vconsole-setup.service, waydroid-container.service, wpa_supplicant.service
> ```
> 
> Also confirmed in journalctl:
> 
> ```
> May 28 07:26:58 thinkbook-16-plus-nixos systemd[1]: Started Tailscale node agent.
> ░░ Subject: A start job for unit tailscaled.service has finished successfully
> ░░ Defined-By: systemd
> ░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
> ░░ 
> ░░ A start job for unit tailscaled.service has finished successfully.
> ░░ 
> ░░ The job identifier is 3587.
> ...
> May 28 07:26:58 thinkbook-16-plus-nixos systemd[1]: Starting Network Manager...
> ░░ Subject: A start job for unit NetworkManager.service has begun execution
> ░░ Defined-By: systemd
> ░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
> ░░ 
> ░░ A start job for unit NetworkManager.service has begun execution.
> ░░ 
> ░░ The job identifier is 3744.
> ...
> May 28 07:26:58 thinkbook-16-plus-nixos systemd[1]: Starting Network Manager Wait Online...
> ░░ Subject: A start job for unit NetworkManager-wait-online.service has begun execution
> ░░ Defined-By: systemd
> ░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
> ░░ 
> ░░ A start job for unit NetworkManager-wait-online.service has begun execution.
> ░░ 
> ░░ The job identifier is 3743.
> ```
> 
> And if I `systemctl stop tailscaled` before `nixos-rebuild switch`, `tailscaled.service` will be started after `NetworkManager.service` is started, and then `NetworkManager-wait-online.service` will exit gracefully.

Thank you for this observation - adding `systemd.services.tailscaled.after = ["NetworkManager-wait-online.service"]` seem to have solved the issue for me
