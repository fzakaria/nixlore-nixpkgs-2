From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: workaround for race condition where wlan device disappears
Date: Fri, 19 Nov 2021 07:27:37 +0000
Message-ID: <141877.rc752916372@nixpkgs.nixlore.dev>
In-Reply-To: <141877.rc737769310@nixpkgs.nixlore.dev>
References: <141877@nixpkgs.nixlore.dev> <141877.rc737769310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141877#discussion_r752916372
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -1,12 +1,21 @@
> [...]
> +
>    cfg = config.networking.wireless.iwd;
>    ini = pkgs.formats.ini { };
> -  configFile = ini.generate "main.conf" cfg.settings;
> -in {
> +  defaults = {
> +    # without UseDefaultInterface, sometimes wlan0 simply goes AWOL with NetworkManager
> +    General.UseDefaultInterface = with config.networking.networkmanager; (enable && (wifi.backend == "iwd"));

I can confirm 1/10 times I see the same behavior. This seems to happen only on cold boot. Next reboot I'm not able to reproduce the issue.
```
nov 19 08:10:49 nixps iwd[914]: Wiphy phy0 will only use the default interface
nov 19 08:10:49 nixps iwd[914]: src/manager.c:manager_interface_dump_callback()
nov 19 08:10:49 nixps iwd[914]: src/manager.c:manager_get_interface_cb()
nov 19 08:10:49 nixps iwd[914]: src/manager.c:manager_config_notify() Notification of command Del Interface(8)
nov 19 08:10:49 nixps iwd[914]: src/netdev.c:netdev_link_notify() event 17 on ifindex 3
nov 19 08:10:49 nixps iwd[914]: src/agent.c:agent_register() agent register called
nov 19 08:10:49 nixps iwd[914]: src/agent.c:agent_register() agent :1.5 path /agent/303855286
nov 19 08:10:49 nixps iwd[914]: src/manager.c:manager_del_interface_cb()
nov 19 08:10:49 nixps iwd[914]: src/manager.c:manager_use_default()
nov 19 08:10:49 nixps iwd[914]: src/netdev.c:netdev_create_from_genl() Created interface wlan0[3 1]
nov 19 08:10:49 nixps iwd[914]: src/netdev.c:netdev_create_from_genl() Skipping duplicate netdev wlan0[3]
nov 19 08:10:49 nixps iwd[914]: src/manager.c:manager_create_interfaces() creating wlan0-p2p
nov 19 08:10:49 nixps iwd[914]: src/wiphy.c:wiphy_update_reg_domain() New reg domain country code for phy0 is 00
nov 19 08:10:49 nixps iwd[914]: RTM_GETLINK error -19: No such device
nov 19 08:10:49 nixps iwd[914]: Could not register frame watch type 00d0: -19
nov 19 08:10:49 nixps iwd[914]: Could not register frame watch type 00d0: -19
nov 19 08:10:49 nixps iwd[914]: Could not register frame watch type 00d0: -19
nov 19 08:10:49 nixps iwd[914]: Could not register frame watch type 00d0: -19
nov 19 08:10:49 nixps iwd[914]: Could not register frame watch type 00d0: -19
nov 19 08:10:49 nixps iwd[914]: src/manager.c:manager_config_notify() Notification of command New Interface(7)
nov 19 08:10:49 nixps iwd[914]: src/manager.c:manager_new_p2p_interface_cb()
nov 19 08:10:49 nixps iwd[914]: src/p2p.c:p2p_device_update_from_genl() Created P2P device 2
nov 19 08:10:49 nixps iwd[914]: src/netdev.c:netdev_link_notify() event 16 on ifindex 4
nov 19 08:10:49 nixps iwd[914]: src/netdev.c:netdev_link_notify() event 16 on ifindex 4
nov 19 08:10:49 nixps iwd[914]: src/netdev.c:netdev_link_notify() event 16 on ifindex 5
nov 19 08:10:49 nixps iwd[914]: src/netdev.c:netdev_link_notify() event 16 on ifindex 5
nov 19 08:10:50 nixps iwd[914]: src/netdev.c:netdev_link_notify() event 16 on ifindex 5
```
