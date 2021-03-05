From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad 2021.1 cannot connect to server
Date: Fri, 05 Mar 2021 18:59:33 +0000
Message-ID: <113589.c791617327@nixpkgs.nixlore.dev>
In-Reply-To: <113589@nixpkgs.nixlore.dev>
References: <113589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113589#issuecomment-791617327
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a similar issue with `2021.2 2021-02-18`, my full config is available here: https://github.com/shazow/nixfiles/blob/1fa955ea1fcb8510561c85feda2993b6647e1056/common/desktop.nix#L98

Some networking-related configs live here: https://github.com/shazow/nixfiles/blob/1fa955ea1fcb8510561c85feda2993b6647e1056/shazowic-corvus.nix

I thought it was related to having tailscale enabled (both being wireguard) but removing tailscale didn't seem to help. I also tried switching from `networking.firewall` to `networking.nftables` but that didn't seem to help.

journalctl _SYSTEMD_UNIT=mullvad-daemon.service
```
Mar 05 10:56:23 [mullvad_daemon::version][INFO] Starting mullvad-daemon - 2021.2 2021-02-18
Mar 05 10:56:23 [mullvad_daemon][INFO] Logging to /var/log/mullvad-vpn
Mar 05 10:56:23 [mullvad_daemon::rpc_uniqueness_check][DEBUG] Failed to locate/connect to another daemon instance, assuming there isn't one
Mar 05 10:56:23 [mullvad_daemon][INFO] Management interface listening on /var/run/mullvad-vpn
Mar 05 10:56:23 [mullvad_rpc::address_cache][DEBUG] Loading API addresses from "/var/cache/mullvad-vpn/api-ip-address.txt"
Mar 05 10:56:23 [mullvad_rpc::address_cache][DEBUG] Using API address: 193.138.218.78:443
Mar 05 10:56:23 [mullvad_daemon::relays][DEBUG] Reading relays from /var/cache/mullvad-vpn/relays.json
Mar 05 10:56:23 [mullvad_daemon::relays][DEBUG] Reading relays from /nix/store/fxbhjwsdhgn4cz0a26i2p86zl1dqh9fs-mullvad-vpn-2021.2/share/mullvad/resources/r>
Mar 05 10:56:23 [mullvad_daemon::relays][INFO] Initialized with 761 cached relays from 2021-03-05 09:53:44.716
Mar 05 10:56:23 [mullvad_daemon::settings][INFO] Loading settings from /etc/mullvad-vpn/settings.json
Mar 05 10:56:23 [mullvad_daemon::version_check][DEBUG] Loading version check cache from /var/cache/mullvad-vpn/version-info.json
Mar 05 10:56:23 [mullvad_daemon::account_history][INFO] Opening account history file in /etc/mullvad-vpn/account-history.json
Mar 05 10:56:23 [mullvad_daemon][DEBUG] No cached target state to load
Mar 05 10:56:23 [talpid_core::firewall][INFO] Resetting firewall policy
Mar 05 10:56:23 [talpid_core::firewall::imp][DEBUG] Removing table and chain from netfilter
Mar 05 10:56:23 [mullvad_daemon][INFO] Account already has wireguard key, starting key rotation.
Mar 05 10:56:23 [mullvad_daemon::wireguard][DEBUG] Starting automatic key rotation job
Mar 05 10:56:23 [talpid_core::firewall][INFO] Resetting firewall policy
Mar 05 10:56:23 [talpid_core::firewall::imp][DEBUG] Removing table and chain from netfilter
Mar 05 10:56:23 [mullvad_rpc::rest][ERROR] HTTP request failed: Hyper error, using address 193.138.218.78:443. Trying next API address: 193.138.218.71:444
Mar 05 10:56:23 [mullvad_daemon::relays][ERROR] Failed to fetch new relay list: Hyper error. Will retry in 59 minutes
Mar 05 11:01:24 [mullvad_daemon::version_check][DEBUG] Writing version check cache to /var/cache/mullvad-vpn/version-info.json
Mar 05 11:01:24 [mullvad_daemon::management_interface][DEBUG] Broadcasting new app version info
Mar 05 11:11:24 [mullvad_rpc::rest][DEBUG] Fetched new API addresses [193.138.218.78:443, 193.138.218.71:444], will fetch again in 24 hours
Mar 05 11:56:25 [mullvad_daemon::relays][DEBUG] Writing relays cache to /var/cache/mullvad-vpn/relays.json
Mar 05 11:56:25 [mullvad_daemon::relays][INFO] Downloaded relay inventory has 761 relays
Mar 05 11:56:25 [mullvad_daemon::management_interface][DEBUG] Broadcasting new relay list
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_account_history
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_tunnel_state
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_settings
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_current_location
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_relay_locations
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_wireguard_key
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_account_data
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_account_history
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_current_version
Mar 05 12:44:05 [mullvad_daemon::management_interface][DEBUG] get_version_info
Mar 05 12:44:05 [mullvad_daemon::geoip][DEBUG] Error: Unable to fetch IPv6 GeoIP location
Mar 05 12:44:05 Caused by: Hyper error
Mar 05 12:44:05 Caused by: error trying to connect: tcp connect error: Network is unreachable (os error 101)
Mar 05 12:44:05 Caused by: tcp connect error: Network is unreachable (os error 101)
Mar 05 12:44:05 Caused by: Network is unreachable (os error 101)
Mar 05 12:44:11 [mullvad_daemon::management_interface][DEBUG] connect_tunnel
Mar 05 12:44:11 [mullvad_daemon][DEBUG] Target state Unsecured => Secured
Mar 05 12:44:11 [mullvad_daemon::relays][DEBUG] Selecting among 53 relays with combined weight 53000
Mar 05 12:44:11 [mullvad_daemon::relays][INFO] Selected relay us105-wireguard at 86.106.121.210
Mar 05 12:44:11 [mullvad_daemon::relays][DEBUG] Relay matched on highest preference for retry attempt 0
Mar 05 12:44:11 [talpid_core::firewall][INFO] Applying firewall policy: Connecting to 86.106.121.210:39140 over UDP with gateways 10.64.0.1,fc00:bbbb:bbbb:b>
Mar 05 12:44:11 [talpid_dbus::network_manager][DEBUG] /etc/resolv.conf differs from reference resolv.conf, therefore NM is not managing DNS
Mar 05 12:44:11 [talpid_core::tunnel::wireguard][DEBUG] Using kernel WireGuard implementation
Mar 05 12:44:11 [talpid_core::routing::imp::imp][DEBUG] Adding routes: {RequiredRoute { prefix: V4(Ipv4Network { addr: 0.0.0.0, prefix: 0 }), node: RealNode>
Mar 05 12:44:11 [mullvad_daemon][DEBUG] New tunnel state: Connecting { endpoint: TunnelEndpoint { endpoint: Endpoint { address: 86.106.121.210:39140, protoc>
Mar 05 12:44:26 [talpid_core::tunnel::wireguard][WARN] Timeout while checking tunnel connection
Mar 05 12:44:26 [talpid_core::tunnel_state_machine::connecting_state][DEBUG] WireGuard tunnel timed out
Mar 05 12:44:26 [talpid_core::tunnel_state_machine::connecting_state][DEBUG] The tunnel disconnected unexpectedly
Mar 05 12:44:26 [talpid_core::tunnel_state_machine::connecting_state][DEBUG] Tunnel monitor exited with block reason: None
Mar 05 12:44:26 [talpid_core::routing::imp::imp][DEBUG] Clearing routes
Mar 05 12:44:26 [talpid_core::routing::imp::imp][ERROR] Failed to remove route - ::/0 via dev wg-mullvad table 1836018789 - Netlink error
Mar 05 12:44:26 [mullvad_daemon][DEBUG] New tunnel state: Disconnecting(Reconnect)
Mar 05 12:44:26 [mullvad_daemon::relays][DEBUG] Selecting among 53 relays with combined weight 53000
Mar 05 12:44:26 [mullvad_daemon::relays][INFO] Selected relay us88-wireguard at 86.106.143.93
Mar 05 12:44:26 [mullvad_daemon::relays][DEBUG] Relay matched on highest preference for retry attempt 1
Mar 05 12:44:26 [talpid_core::firewall][INFO] Applying firewall policy: Connecting to 86.106.143.93:53 over UDP with gateways 10.64.0.1,fc00:bbbb:bbbb:bb01:>
Mar 05 12:44:26 [talpid_dbus::network_manager][DEBUG] /etc/resolv.conf differs from reference resolv.conf, therefore NM is not managing DNS
Mar 05 12:44:26 [talpid_core::tunnel::wireguard][DEBUG] Using kernel WireGuard implementation
Mar 05 12:44:26 [talpid_core::routing::imp::imp][DEBUG] Adding routes: {RequiredRoute { prefix: V4(Ipv4Network { addr: 0.0.0.0, prefix: 0 }), node: RealNode>
Mar 05 12:44:26 [mullvad_daemon][DEBUG] New tunnel state: Connecting { endpoint: TunnelEndpoint { endpoint: Endpoint { address: 86.106.143.93:53, protocol: >
Mar 05 12:44:41 [talpid_core::tunnel::wireguard][WARN] Timeout while checking tunnel connection
Mar 05 12:44:42 [talpid_core::tunnel_state_machine::connecting_state][DEBUG] WireGuard tunnel timed out
Mar 05 12:44:42 [talpid_core::tunnel_state_machine::connecting_state][DEBUG] Tunnel monitor exited with block reason: None
Mar 05 12:44:42 [talpid_core::tunnel_state_machine::connecting_state][DEBUG] The tunnel disconnected unexpectedly
Mar 05 12:44:42 [talpid_core::routing::imp::imp][DEBUG] Clearing routes
Mar 05 12:44:42 [talpid_core::routing::imp::imp][ERROR] Failed to remove route - ::/0 via dev wg-mullvad table 1836018789 - Netlink error
Mar 05 12:44:42 [mullvad_daemon][DEBUG] New tunnel state: Disconnecting(Reconnect)
Mar 05 12:44:42 [mullvad_daemon::relays][DEBUG] Selecting among 20 relays with combined weight 18200
Mar 05 12:44:42 [mullvad_daemon::relays][INFO] Selected relay us-nyc-219 at 86.106.121.119
Mar 05 12:44:42 [mullvad_daemon::relays][DEBUG] Relay matched on highest preference for retry attempt 2
Mar 05 12:44:42 [talpid_core::firewall][INFO] Applying firewall policy: Connecting to 86.106.121.119:1196 over UDP with gateways , Allowing LAN
Mar 05 12:44:42 [talpid_core::tunnel::openvpn][DEBUG] Writing credentials to /tmp/ad14b204-7cbd-4184-8a6d-34d5520df83f
Mar 05 12:44:42 [talpid_core::process::openvpn][DEBUG] Building expression: /nix/store/fxbhjwsdhgn4cz0a26i2p86zl1dqh9fs-mullvad-vpn-2021.2/share/mullvad/res>
Mar 05 12:44:42 [mullvad_daemon][DEBUG] New tunnel state: Connecting { endpoint: TunnelEndpoint { endpoint: Endpoint { address: 86.106.121.119:1196, protoco>
Mar 05 12:44:44 [talpid_core::tunnel::openvpn::event_server][INFO] OpenVPN event Request { metadata: MetadataMap { headers: {"te": "trailers", "content-type>
Mar 05 12:44:44 [talpid_core::routing::imp::imp][DEBUG] Adding routes: {RequiredRoute { prefix: V4(Ipv4Network { addr: 0.0.0.0, prefix: 0 }), node: RealNode>
Mar 05 12:44:44 [talpid_core::tunnel::openvpn::event_server][INFO] OpenVPN event Request { metadata: MetadataMap { headers: {"te": "trailers", "content-type>
Mar 05 12:44:44 [talpid_core::firewall][INFO] Applying firewall policy: Connected to 86.106.121.119:1196 over UDP over "tun0" (ip: 10.10.0.9,fdda:d0d0:cafe:>
Mar 05 12:44:44 [talpid_core::dns][INFO] Setting DNS servers to 10.10.0.1, fdda:d0d0:cafe:1196::
Mar 05 12:44:44 [talpid_dbus::network_manager][DEBUG] /etc/resolv.conf differs from reference resolv.conf, therefore NM is not managing DNS
Mar 05 12:44:44 [talpid_core::dns::imp::static_resolv_conf][DEBUG] No DNS state backup to restore
Mar 05 12:44:44 [talpid_core::dns::imp][DEBUG] Managing DNS via /etc/resolv.conf
Mar 05 12:44:44 [mullvad_daemon][DEBUG] New tunnel state: Connected { endpoint: TunnelEndpoint { endpoint: Endpoint { address: 86.106.121.119:1196, protocol>
Mar 05 12:44:44 [mullvad_daemon::management_interface][DEBUG] get_current_location
Mar 05 12:44:54 [mullvad_daemon][WARN] Unable to fetch GeoIP location: Error: Request timed out
Mar 05 12:44:54 Caused by: deadline has elapsed
...
```
