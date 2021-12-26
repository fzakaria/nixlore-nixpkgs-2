From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Network connectivity unstable with dhcpcd privsep enabled
Date: Sun, 26 Dec 2021 22:58:55 +0000
Message-ID: <152288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152288
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since commit 8072ee22f2c8bbe7c2120ab9bd605de4560cf905 my network connectivity seems to be reset every few seconds.

### Additional context
System logs
```
Dec 27 09:38:49 g wpa_supplicant[1503]: wlp0s20f3: WPA: Key negotiation completed with b0:95:75:56:52:f0 [PTK=CCMP GTK=CCMP]
Dec 27 09:38:49 g wpa_supplicant[1503]: wlp0s20f3: CTRL-EVENT-CONNECTED - Connection to b0:95:75:56:52:f0 completed [id=0 id_str=]
Dec 27 09:38:49 g kernel: IPv6: ADDRCONF(NETDEV_CHANGE): wlp0s20f3: link becomes ready
Dec 27 09:38:49 g dhcpcd[862]: wlp0s20f3: carrier acquired
Dec 27 09:38:49 g dhcpcd[862]: wlp0s20f3: IAID e0:71:5a:0c
Dec 27 09:38:49 g dhcpcd[862]: wlp0s20f3: adding address fe80::666e:e0ff:fe71:5a0c
Dec 27 09:38:49 g avahi-daemon[825]: Joining mDNS multicast group on interface wlp0s20f3.IPv6 with address fe80::666e:e0ff:fe71:5a0c.
Dec 27 09:38:49 g avahi-daemon[825]: New relevant interface wlp0s20f3.IPv6 for mDNS.
Dec 27 09:38:49 g wpa_supplicant[1503]: wlp0s20f3: CTRL-EVENT-SIGNAL-CHANGE above=0 signal=-71 noise=9999 txrate=26000
Dec 27 09:38:49 g avahi-daemon[825]: Registering new address record for fe80::666e:e0ff:fe71:5a0c on wlp0s20f3.*.
Dec 27 09:38:49 g avahi-daemon[825]: Withdrawing address record for fe80::666e:e0ff:fe71:5a0c on wlp0s20f3.
Dec 27 09:38:49 g avahi-daemon[825]: Leaving mDNS multicast group on interface wlp0s20f3.IPv6 with address fe80::666e:e0ff:fe71:5a0c.
Dec 27 09:38:49 g avahi-daemon[825]: Interface wlp0s20f3.IPv6 no longer relevant for mDNS.
Dec 27 09:38:49 g avahi-daemon[825]: Joining mDNS multicast group on interface wlp0s20f3.IPv6 with address fe80::35f0:33b:be4c:aba3.
Dec 27 09:38:49 g avahi-daemon[825]: New relevant interface wlp0s20f3.IPv6 for mDNS.
Dec 27 09:38:49 g avahi-daemon[825]: Registering new address record for fe80::35f0:33b:be4c:aba3 on wlp0s20f3.*.
Dec 27 09:38:49 g dhcpcd[862]: wlp0s20f3: soliciting an IPv6 router
Dec 27 09:38:50 g dhcpcd[862]: wlp0s20f3: rebinding lease of 10.10.0.113
Dec 27 09:38:50 g dhcpcd[862]: wlp0s20f3: probing address 10.10.0.113/24
Dec 27 09:38:51 g avahi-daemon[825]: Joining mDNS multicast group on interface wlp0s20f3.IPv4 with address 10.10.0.113.
Dec 27 09:38:51 g avahi-daemon[825]: New relevant interface wlp0s20f3.IPv4 for mDNS.
Dec 27 09:38:51 g avahi-daemon[825]: Registering new address record for 10.10.0.113 on wlp0s20f3.IPv4.
Dec 27 09:38:51 g nscd[15638]: 15638 monitored file `/etc/resolv.conf` was written to
Dec 27 09:38:51 g systemd[1]: Stopping Name Service Cache Daemon...
░░ Subject: A stop job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit nscd.service has begun execution.
░░ 
░░ The job identifier is 7411.
Dec 27 09:38:51 g avahi-daemon[825]: Got SIGHUP, reloading.
Dec 27 09:38:51 g avahi-daemon[825]: Failed to read /etc/avahi/services.
Dec 27 09:38:51 g systemd[1]: nscd.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit nscd.service has successfully entered the 'dead' state.
Dec 27 09:38:51 g systemd[1]: Stopped Name Service Cache Daemon.
░░ Subject: A stop job for unit nscd.service has finished
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit nscd.service has finished.
░░ 
░░ The job identifier is 7411 and the job result is done.
Dec 27 09:38:51 g systemd[1]: Starting Name Service Cache Daemon...
░░ Subject: A start job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has begun execution.
░░ 
░░ The job identifier is 7411.
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/passwd` (1)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/group` (3)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/hosts` (4)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/resolv.conf` (5)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/services` (6)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/netgroup` (7)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:51 g nscd[15766]: 15766 monitoring directory `/etc` (2)
Dec 27 09:38:51 g systemd[1]: Started Name Service Cache Daemon.
░░ Subject: A start job for unit nscd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has finished successfully.
░░ 
░░ The job identifier is 7411.
Dec 27 09:38:51 g cupsd[1272]: Expiring subscriptions...
Dec 27 09:38:52 g cupsd[1272]: Expiring subscriptions...
Dec 27 09:38:52 g systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit NetworkManager-dispatcher.service has successfully entered the 'dead' state.
Dec 27 09:38:56 g dhcpcd[862]: wlp0s20f3: leased 10.10.0.113 for 86400 seconds
Dec 27 09:38:56 g dhcpcd[862]: wlp0s20f3: adding route to 10.10.0.0/24
Dec 27 09:38:56 g dhcpcd[862]: wlp0s20f3: adding default route via 10.10.0.1
Dec 27 09:38:57 g dhcpcd[862]: wlp0s20f3: Router Advertisement from fe80::b295:75ff:fe56:52ee
Dec 27 09:38:57 g NetworkManager[1125]: <warn>  [1640558337.1529] device (wlp0s20f3): failure to start DHCPv6: failed to start client: Address already in use
Dec 27 09:38:57 g kernel: wlp0s20f3: deauthenticating from b0:95:75:56:52:f0 by local choice (Reason: 3=DEAUTH_LEAVING)
Dec 27 09:38:57 g wpa_supplicant[1503]: wlp0s20f3: CTRL-EVENT-DISCONNECTED bssid=b0:95:75:56:52:f0 reason=3 locally_generated=1
Dec 27 09:38:57 g dhcpcd[862]: wlp0s20f3: soliciting a DHCPv6 lease
Dec 27 09:38:57 g avahi-daemon[825]: Interface wlp0s20f3.IPv6 no longer relevant for mDNS.
Dec 27 09:38:57 g avahi-daemon[825]: Leaving mDNS multicast group on interface wlp0s20f3.IPv6 with address fe80::35f0:33b:be4c:aba3.
Dec 27 09:38:57 g dhcpcd[862]: wlp0s20f3: carrier lost
Dec 27 09:38:57 g avahi-daemon[825]: Interface wlp0s20f3.IPv4 no longer relevant for mDNS.
Dec 27 09:38:57 g avahi-daemon[825]: Leaving mDNS multicast group on interface wlp0s20f3.IPv4 with address 10.10.0.113.
Dec 27 09:38:57 g avahi-daemon[825]: Withdrawing address record for fe80::35f0:33b:be4c:aba3 on wlp0s20f3.
Dec 27 09:38:57 g avahi-daemon[825]: Withdrawing address record for 10.10.0.113 on wlp0s20f3.
Dec 27 09:38:57 g avahi-daemon[825]: Joining mDNS multicast group on interface wlp0s20f3.IPv4 with address 10.10.0.113.
Dec 27 09:38:57 g avahi-daemon[825]: New relevant interface wlp0s20f3.IPv4 for mDNS.
Dec 27 09:38:57 g wpa_supplicant[1503]: dbus: wpa_dbus_property_changed: no property SessionLength in object /fi/w1/wpa_supplicant1/Interfaces/0
Dec 27 09:38:57 g avahi-daemon[825]: Registering new address record for 10.10.0.113 on wlp0s20f3.IPv4.
Dec 27 09:38:57 g avahi-daemon[825]: Withdrawing address record for 10.10.0.113 on wlp0s20f3.
Dec 27 09:38:57 g avahi-daemon[825]: Leaving mDNS multicast group on interface wlp0s20f3.IPv4 with address 10.10.0.113.
Dec 27 09:38:57 g avahi-daemon[825]: Interface wlp0s20f3.IPv4 no longer relevant for mDNS.
Dec 27 09:38:57 g dhcpcd[862]: wlp0s20f3: deleting route to 10.10.0.0/24
Dec 27 09:38:57 g dhcpcd[862]: wlp0s20f3: deleting default route via 10.10.0.1
Dec 27 09:38:57 g wpa_supplicant[1503]: wlp0s20f3: CTRL-EVENT-REGDOM-CHANGE init=DRIVER type=WORLD
Dec 27 09:38:57 g dhcpcd[862]: wlp0s20f3: old hardware address: 64:6e:e0:71:5a:0c
Dec 27 09:38:57 g dhcpcd[862]: wlp0s20f3: new hardware address: f6:3a:a3:09:20:16
Dec 27 09:38:58 g nscd[15766]: 15766 monitored file `/etc/resolv.conf` was written to
Dec 27 09:38:58 g systemd[1]: Stopping Name Service Cache Daemon...
░░ Subject: A stop job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit nscd.service has begun execution.
░░ 
░░ The job identifier is 7469.
Dec 27 09:38:58 g systemd[1]: nscd.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit nscd.service has successfully entered the 'dead' state.
Dec 27 09:38:58 g systemd[1]: Stopped Name Service Cache Daemon.
░░ Subject: A stop job for unit nscd.service has finished
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit nscd.service has finished.
░░ 
░░ The job identifier is 7469 and the job result is done.
Dec 27 09:38:58 g avahi-daemon[825]: Got SIGHUP, reloading.
Dec 27 09:38:58 g avahi-daemon[825]: Failed to read /etc/avahi/services.
Dec 27 09:38:58 g systemd[1]: Starting Name Service Cache Daemon...
░░ Subject: A start job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has begun execution.
░░ 
░░ The job identifier is 7469.
Dec 27 09:38:58 g NetworkManager[1125]: <warn>  [1640558338.4608] device (wlp0s20f3): Activation: failed for connection 'aho5'
Dec 27 09:38:58 g wpa_supplicant[1503]: wlp0s20f3: Reject scan trigger since one is already pending
Dec 27 09:38:58 g dbus-daemon[827]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.7' (uid=0 pid=1125 comm="/nix/store/1v3gvkz9gznarwq0kwxj1w9aj3airwag-networ" label="kernel")
Dec 27 09:38:58 g avahi-daemon[825]: Joining mDNS multicast group on interface wlp0s20f3.IPv4 with address 10.10.0.113.
Dec 27 09:38:58 g avahi-daemon[825]: New relevant interface wlp0s20f3.IPv4 for mDNS.
Dec 27 09:38:58 g avahi-daemon[825]: Registering new address record for 10.10.0.113 on wlp0s20f3.IPv4.
Dec 27 09:38:58 g avahi-daemon[825]: Joining mDNS multicast group on interface wlp0s20f3.IPv6 with address fe80::35f0:33b:be4c:aba3.
Dec 27 09:38:58 g avahi-daemon[825]: New relevant interface wlp0s20f3.IPv6 for mDNS.
Dec 27 09:38:58 g avahi-daemon[825]: Registering new address record for fe80::35f0:33b:be4c:aba3 on wlp0s20f3.*.
Dec 27 09:38:58 g avahi-daemon[825]: Withdrawing address record for fe80::35f0:33b:be4c:aba3 on wlp0s20f3.
Dec 27 09:38:58 g avahi-daemon[825]: Leaving mDNS multicast group on interface wlp0s20f3.IPv6 with address fe80::35f0:33b:be4c:aba3.
Dec 27 09:38:58 g avahi-daemon[825]: Interface wlp0s20f3.IPv6 no longer relevant for mDNS.
Dec 27 09:38:58 g systemd[1]: Starting Network Manager Script Dispatcher Service...
░░ Subject: A start job for unit NetworkManager-dispatcher.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit NetworkManager-dispatcher.service has begun execution.
░░ 
░░ The job identifier is 7527.
Dec 27 09:38:58 g avahi-daemon[825]: Withdrawing address record for 10.10.0.113 on wlp0s20f3.
Dec 27 09:38:58 g avahi-daemon[825]: Leaving mDNS multicast group on interface wlp0s20f3.IPv4 with address 10.10.0.113.
Dec 27 09:38:58 g avahi-daemon[825]: Interface wlp0s20f3.IPv4 no longer relevant for mDNS.
Dec 27 09:38:58 g wpa_supplicant[1503]: wlp0s20f3: Reject scan trigger since one is already pending
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/passwd` (1)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/group` (3)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/hosts` (4)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/resolv.conf` (5)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/services` (6)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/netgroup` (7)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring file `/etc/nsswitch.conf` (8)
Dec 27 09:38:58 g nscd[15985]: 15985 monitoring directory `/etc` (2)
Dec 27 09:38:58 g dbus-daemon[827]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Dec 27 09:38:58 g systemd[1]: Started Name Service Cache Daemon.
░░ Subject: A start job for unit nscd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has finished successfully.
░░ 
░░ The job identifier is 7469.
Dec 27 09:38:58 g systemd[1]: Started Network Manager Script Dispatcher Service.
░░ Subject: A start job for unit NetworkManager-dispatcher.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit NetworkManager-dispatcher.service has finished successfully.
░░ 
░░ The job identifier is 7527.
```
### Notify maintainers
Relates to PR #147516 @pennae

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.87, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-22.05pre340506.5c37ad87222"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152288
