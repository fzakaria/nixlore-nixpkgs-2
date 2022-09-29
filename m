From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Thu, 29 Sep 2022 12:38:41 +0000
Message-ID: <122547.c1262218202@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1262218202
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be working well on my laptop! ([my config is public here](https://github.com/lilyinstarlight/foosteros))

I am getting a number of errors like this in system journal, though, since it looks like it includes `/nix/store/[hash]-system-path/{etc,share}/dbus-1` as well as the `/{etc,share}/dbus-1` directories in individual packages (which should all be in the system-path derivation):

`journalctl -p err --unit dbus-broker --user-unit dbus-broker`
```
Sep 29 07:35:53 bina dbus-broker-launch[2045]: Ignoring duplicate name 'fi.w1.wpa_supplicant1' in service file '/nix/store/7sskwawd3g3qz8ddb7nsy0kp4jz7pq5y-wpa_supplicant-2.10/share/dbus-1/system-services/fi.w1.wpa_supplicant1.service'
Sep 29 07:35:53 bina dbus-broker-launch[2045]: Ignoring duplicate name 'org.freedesktop.UDisks2' in service file '/nix/store/1c68mg7xl9hgj225js56y7qr7j0m74jw-udisks-2.9.4/share/dbus-1/system-services/org.freedesktop.UDisks2.service'
Sep 29 07:35:53 bina dbus-broker-launch[2045]: Ignoring duplicate name 'org.freedesktop.fwupd' in service file '/nix/store/1qz7zzivc586k0vcvh8lvk4fl9pr601f-fwupd-1.8.4/share/dbus-1/system-services/org.freedesktop.fwupd.service'
Sep 29 07:35:53 bina dbus-broker-launch[2045]: Ignoring duplicate name 'org.bluez.mesh' in service file '/nix/store/9q0wdzykw3f24hr85bdgy2ilk8vngwjb-bluez-5.65/share/dbus-1/system-services/org.bluez.mesh.service'
Sep 29 07:35:53 bina dbus-broker-launch[2045]: Ignoring duplicate name 'org.bluez' in service file '/nix/store/9q0wdzykw3f24hr85bdgy2ilk8vngwjb-bluez-5.65/share/dbus-1/system-services/org.bluez.service'
Sep 29 07:35:53 bina dbus-broker-launch[2045]: Ignoring duplicate name 'org.freedesktop.RealtimeKit1' in service file '/nix/store/0b1xj8yvkavy5wskv05dnh9ycgkydpv6-rtkit-0.13/share/dbus-1/system-services/org.freedesktop.RealtimeKit1.service'
Sep 29 07:35:53 bina dbus-broker-launch[2045]: Ignoring duplicate name 'org.freedesktop.PolicyKit1' in service file '/nix/store/pp867q6b9bjg1xs7lxdfj22svz38a890-polkit-121/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service'
Sep 29 07:36:02 bina dbus-broker-launch[2494]: Ignoring duplicate name 'ca.desrt.dconf' in service file '/nix/store/42l0fdxprcxy3wxx4fa7pqwwq4fxcmpx-system-path/share/dbus-1/services/ca.desrt.dconf.service'
Sep 29 07:36:02 bina dbus-broker-launch[2494]: Ignoring duplicate name 'org.freedesktop.Notifications' in service file '/nix/store/42l0fdxprcxy3wxx4fa7pqwwq4fxcmpx-system-path/share/dbus-1/services/fr.emersion.mako.service'
Sep 29 07:36:02 bina dbus-broker-launch[2494]: Ignoring duplicate name 'io.github.Qalculate.SearchProvider' in service file '/nix/store/42l0fdxprcxy3wxx4fa7pqwwq4fxcmpx-system-path/share/dbus-1/services/io.github.Qalculate.SearchProvider.service'
Sep 29 07:36:02 bina dbus-broker-launch[2494]: Ignoring duplicate name 'org.bluez.obex' in service file '/nix/store/42l0fdxprcxy3wxx4fa7pqwwq4fxcmpx-system-path/share/dbus-1/services/org.bluez.obex.service'
Sep 29 07:36:02 bina dbus-broker-launch[2494]: Ignoring duplicate name 'org.fcitx.Fcitx5' in service file '/nix/store/42l0fdxprcxy3wxx4fa7pqwwq4fxcmpx-system-path/share/dbus-1/services/org.fcitx.Fcitx5.service'
Sep 29 07:36:02 bina dbus-broker-launch[2494]: Ignoring duplicate name 'org.freedesktop.systemd1' in service file '/nix/store/42l0fdxprcxy3wxx4fa7pqwwq4fxcmpx-system-path/share/dbus-1/services/org.freedesktop.systemd1.service'
Sep 29 07:36:02 bina dbus-broker-launch[2494]: Ignoring duplicate name 'org.mpris.MediaPlayer2.playerctld' in service file '/nix/store/42l0fdxprcxy3wxx4fa7pqwwq4fxcmpx-system-path/share/dbus-1/services/org.mpris.MediaPlayer2.playerctld.service'
Sep 29 07:36:02 bina dbus-broker-launch[2494]: Ignoring duplicate name 'org.bluez.obex' in service file '/nix/store/9q0wdzykw3f24hr85bdgy2ilk8vngwjb-bluez-5.65/share/dbus-1/services/org.bluez.obex.service'
Sep 29 07:36:02 bina dbus-broker-launch[2494]: Ignoring duplicate name 'ca.desrt.dconf' in service file '/nix/store/v4mc0k7z24nzibc3rm9yzdy98ylq99r7-dconf-0.40.0/share/dbus-1/services/ca.desrt.dconf.service'
```
`/etc/dbus-1/system.conf`
```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE busconfig SYSTEM "busconfig.dtd">
<busconfig>

  <!-- Our well-known bus type, do not change this -->
  <type>system</type>

  <!-- Run as special user -->
  <user>messagebus</user>

  <!-- Fork into daemon mode -->
  <fork/>

  <!-- We use system service launching using a helper -->
  

  <!-- This is a setuid helper that is used to launch system services -->
  

  <!-- Write a pid file -->
  <pidfile>/run/dbus/pid</pidfile>

  <!-- Enable logging to syslog -->
  <syslog/>

  <!-- Only allow socket-credentials-based authentication -->
  <auth>EXTERNAL</auth>

  <!-- Only listen on a local socket. (abstract=/path/to/socket 
       means use abstract namespace, don't really create filesystem 
       file; only Linux supports this. Use path=/whatever on other 
       systems.) -->
  <listen>unix:path=/run/dbus/system_bus_socket</listen>

  <policy context="default">
    <!-- All users can connect to system bus -->
    <allow user="*"/>

    <!-- Holes must be punched in service configuration files for
         name ownership and sending method calls -->
    <deny own="*"/>
    <deny send_type="method_call"/>

    <!-- Signals and reply messages (method returns, errors) are allowed
         by default -->
    <allow send_type="signal"/>
    <allow send_requested_reply="true" send_type="method_return"/>
    <allow send_requested_reply="true" send_type="error"/>

    <!-- All messages may be received by default -->
    <allow receive_type="method_call"/>
    <allow receive_type="method_return"/>
    <allow receive_type="error"/>
    <allow receive_type="signal"/>

    <!-- Allow anyone to talk to the message bus -->
    <allow send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.DBus"/>
    <allow send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.DBus.Introspectable"/>
    <allow send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.DBus.Properties"/>
    <allow send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.DBus.Containers1"/>
    <!-- But disallow some specific bus services -->
    <deny send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.DBus" send_member="UpdateActivationEnvironment"/>
    <deny send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.DBus.Debug.Stats"/>
    <deny send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.systemd1.Activator"/>
  </policy>

  <!-- Only systemd, which runs as root, may report activation failures. -->
  <policy user="root">
    <allow send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.systemd1.Activator"/>
  </policy>

  <!-- root may monitor the system bus. -->
  <policy user="root">
    <allow send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.DBus.Monitoring"/>
  </policy>

  <!-- If the Stats interface was enabled at compile-time, root may use it.
       Copy this into system.local.conf or system.d/*.conf if you want to
       enable other privileged users to view statistics and debug info -->
  <policy user="root">
    <allow send_destination="org.freedesktop.DBus" send_interface="org.freedesktop.DBus.Debug.Stats"/>
  </policy>

  <!-- Include legacy configuration location -->
  

  <!-- The defaults for these limits are hard-coded in dbus-daemon.
       Some clarifications:
       Times are in milliseconds (ms); 1000ms = 1 second
       133169152 bytes = 127 MiB
       33554432 bytes = 32 MiB
       150000ms = 2.5 minutes -->
  <!-- <limit name="max_incoming_bytes">133169152</limit> -->
  <!-- <limit name="max_incoming_unix_fds">64</limit> -->
  <!-- <limit name="max_outgoing_bytes">133169152</limit> -->
  <!-- <limit name="max_outgoing_unix_fds">64</limit> -->
  <!-- <limit name="max_message_size">33554432</limit> -->
  <!-- <limit name="max_message_unix_fds">16</limit> -->
  <!-- <limit name="service_start_timeout">25000</limit> -->
  <!-- <limit name="auth_timeout">5000</limit> -->
  <!-- <limit name="pending_fd_timeout">150000</limit> -->
  <!-- <limit name="max_completed_connections">2048</limit> -->
  <!-- <limit name="max_incomplete_connections">64</limit> -->
  <!-- <limit name="max_connections_per_user">256</limit> -->
  <!-- <limit name="max_pending_service_starts">512</limit> -->
  <!-- <limit name="max_names_per_connection">512</limit> -->
  <!-- <limit name="max_match_rules_per_connection">512</limit> -->
  <!-- <limit name="max_replies_per_connection">128</limit> -->

  <!-- Config files are placed here that among other things, punch 
       holes in the above policy for specific services. -->
  

  

  <!-- This is included last so local configuration can override what's 
       in this standard file -->
  

  

<apparmor mode="disabled"/><servicehelper>/run/wrappers/bin/dbus-daemon-launch-helper</servicehelper><servicedir>/nix/store/a0kzab6vzgp0h1x1sj6ywgvgaj4676qp-dbus-1.14.0/share/dbus-1/system-services</servicedir><includedir>/nix/store/a0kzab6vzgp0h1x1sj6ywgvgaj4676qp-dbus-1.14.0/etc/dbus-1/system.d</includedir><includedir>/nix/store/a0kzab6vzgp0h1x1sj6ywgvgaj4676qp-dbus-1.14.0/share/dbus-1/system.d</includedir><servicedir>/nix/store/nl9v5h4iwqr87n1cdx3629712nk2myj2-system-path/share/dbus-1/system-services</servicedir><includedir>/nix/store/nl9v5h4iwqr87n1cdx3629712nk2myj2-system-path/etc/dbus-1/system.d</includedir><includedir>/nix/store/nl9v5h4iwqr87n1cdx3629712nk2myj2-system-path/share/dbus-1/system.d</includedir><servicedir>/nix/store/7sskwawd3g3qz8ddb7nsy0kp4jz7pq5y-wpa_supplicant-2.10/share/dbus-1/system-services</servicedir><includedir>/nix/store/7sskwawd3g3qz8ddb7nsy0kp4jz7pq5y-wpa_supplicant-2.10/etc/dbus-1/system.d</includedir><includedir>/nix/store/7sskwawd3g3qz8ddb7nsy0kp4jz7pq5y-wpa_supplicant-2.10/share/dbus-1/system.d</includedir><servicedir>/nix/store/1c68mg7xl9hgj225js56y7qr7j0m74jw-udisks-2.9.4/share/dbus-1/system-services</servicedir><includedir>/nix/store/1c68mg7xl9hgj225js56y7qr7j0m74jw-udisks-2.9.4/etc/dbus-1/system.d</includedir><includedir>/nix/store/1c68mg7xl9hgj225js56y7qr7j0m74jw-udisks-2.9.4/share/dbus-1/system.d</includedir><servicedir>/nix/store/1qz7zzivc586k0vcvh8lvk4fl9pr601f-fwupd-1.8.4/share/dbus-1/system-services</servicedir><includedir>/nix/store/1qz7zzivc586k0vcvh8lvk4fl9pr601f-fwupd-1.8.4/etc/dbus-1/system.d</includedir><includedir>/nix/store/1qz7zzivc586k0vcvh8lvk4fl9pr601f-fwupd-1.8.4/share/dbus-1/system.d</includedir><servicedir>/nix/store/9q0wdzykw3f24hr85bdgy2ilk8vngwjb-bluez-5.65/share/dbus-1/system-services</servicedir><includedir>/nix/store/9q0wdzykw3f24hr85bdgy2ilk8vngwjb-bluez-5.65/etc/dbus-1/system.d</includedir><includedir>/nix/store/9q0wdzykw3f24hr85bdgy2ilk8vngwjb-bluez-5.65/share/dbus-1/system.d</includedir><servicedir>/nix/store/0b1xj8yvkavy5wskv05dnh9ycgkydpv6-rtkit-0.13/share/dbus-1/system-services</servicedir><includedir>/nix/store/0b1xj8yvkavy5wskv05dnh9ycgkydpv6-rtkit-0.13/etc/dbus-1/system.d</includedir><includedir>/nix/store/0b1xj8yvkavy5wskv05dnh9ycgkydpv6-rtkit-0.13/share/dbus-1/system.d</includedir><servicedir>/nix/store/pp867q6b9bjg1xs7lxdfj22svz38a890-polkit-121/share/dbus-1/system-services</servicedir><includedir>/nix/store/pp867q6b9bjg1xs7lxdfj22svz38a890-polkit-121/etc/dbus-1/system.d</includedir><includedir>/nix/store/pp867q6b9bjg1xs7lxdfj22svz38a890-polkit-121/share/dbus-1/system.d</includedir><servicedir>/nix/store/2b7a3a10sq82jb3znzb35mxczl14sm9h-gcr-3.41.1/share/dbus-1/system-services</servicedir><includedir>/nix/store/2b7a3a10sq82jb3znzb35mxczl14sm9h-gcr-3.41.1/etc/dbus-1/system.d</includedir><includedir>/nix/store/2b7a3a10sq82jb3znzb35mxczl14sm9h-gcr-3.41.1/share/dbus-1/system.d</includedir><servicedir>/nix/store/v4mc0k7z24nzibc3rm9yzdy98ylq99r7-dconf-0.40.0/share/dbus-1/system-services</servicedir><includedir>/nix/store/v4mc0k7z24nzibc3rm9yzdy98ylq99r7-dconf-0.40.0/etc/dbus-1/system.d</includedir><includedir>/nix/store/v4mc0k7z24nzibc3rm9yzdy98ylq99r7-dconf-0.40.0/share/dbus-1/system.d</includedir><servicedir>/nix/store/1fyf1sj4yffmmhcwpvjjlm63sw1da23i-xdg-desktop-portal-1.15.0/share/dbus-1/system-services</servicedir><includedir>/nix/store/1fyf1sj4yffmmhcwpvjjlm63sw1da23i-xdg-desktop-portal-1.15.0/etc/dbus-1/system.d</includedir><includedir>/nix/store/1fyf1sj4yffmmhcwpvjjlm63sw1da23i-xdg-desktop-portal-1.15.0/share/dbus-1/system.d</includedir><servicedir>/nix/store/avjx7545ki9jvwy0q66s901dzyc4zc25-xdg-desktop-portal-gtk-1.14.0/share/dbus-1/system-services</servicedir><includedir>/nix/store/avjx7545ki9jvwy0q66s901dzyc4zc25-xdg-desktop-portal-gtk-1.14.0/etc/dbus-1/system.d</includedir><includedir>/nix/store/avjx7545ki9jvwy0q66s901dzyc4zc25-xdg-desktop-portal-gtk-1.14.0/share/dbus-1/system.d</includedir><servicedir>/nix/store/s57zd9vjkffczk6fm623f44ghnl07jd5-xdg-desktop-portal-wlr-0.6.0/share/dbus-1/system-services</servicedir><includedir>/nix/store/s57zd9vjkffczk6fm623f44ghnl07jd5-xdg-desktop-portal-wlr-0.6.0/etc/dbus-1/system.d</includedir><includedir>/nix/store/s57zd9vjkffczk6fm623f44ghnl07jd5-xdg-desktop-portal-wlr-0.6.0/share/dbus-1/system.d</includedir></busconfig>
```
`/etc/dbus-1/session.conf`
```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE busconfig SYSTEM "busconfig.dtd">
<busconfig>
    <!-- Our well-known bus type, don't change this -->
    <type>session</type>
    <!-- If we fork, keep the user's original umask to avoid affecting
       the behavior of child processes. -->
    <keep_umask/>
    <listen>unix:tmpdir=/tmp</listen>
    <!-- On Unix systems, the most secure authentication mechanism is
  EXTERNAL, which uses credential-passing over Unix sockets.

  This authentication mechanism is not available on Windows,
  is not suitable for use with the tcp: or nonce-tcp: transports,
  and will not work on obscure flavours of Unix that do not have
  a supported credentials-passing mechanism. On those platforms/transports,
  comment out the <auth> element to allow fallback to DBUS_COOKIE_SHA1. -->
    <auth>EXTERNAL</auth>
    <standard_session_servicedirs/>
    <policy context="default">
        <!-- Allow everything to be sent -->
        <allow send_destination="*" eavesdrop="true"/>
        <!-- Allow everything to be received -->
        <allow eavesdrop="true"/>
        <!-- Allow anyone to own anything -->
        <allow own="*"/>
    </policy>
    <!-- Include legacy configuration location -->
    <!-- Config files are placed here that among other things, 
       further restrict the above policy for specific services. -->
    <!-- This is included last so local configuration can override what's 
       in this standard file -->
    <!-- For the session bus, override the default relatively-low limits 
       with essentially infinite limits, since the bus is just running 
       as the user anyway, using up bus resources is not something we need 
       to worry about. In some cases, we do set the limits lower than 
       "all available memory" if exceeding the limit is almost certainly a bug, 
       having the bus enforce a limit is nicer than a huge memory leak. But the 
       intent is that these limits should never be hit. -->
    <!-- the memory limits are 1G instead of say 4G because they can't exceed 32-bit signed int max -->
    <limit name="max_incoming_bytes">1000000000</limit>
    <limit name="max_incoming_unix_fds">250000000</limit>
    <limit name="max_outgoing_bytes">1000000000</limit>
    <limit name="max_outgoing_unix_fds">250000000</limit>
    <limit name="max_message_size">1000000000</limit>
    <!-- We do not override max_message_unix_fds here since the in-kernel
       limit is also relatively low -->
    <limit name="service_start_timeout">120000</limit>
    <limit name="auth_timeout">240000</limit>
    <limit name="pending_fd_timeout">150000</limit>
    <limit name="max_completed_connections">100000</limit>
    <limit name="max_incomplete_connections">10000</limit>
    <limit name="max_connections_per_user">100000</limit>
    <limit name="max_pending_service_starts">10000</limit>
    <limit name="max_names_per_connection">50000</limit>
    <limit name="max_match_rules_per_connection">50000</limit>
    <limit name="max_replies_per_connection">50000</limit>
    <apparmor mode="disabled"/>
    <servicedir>/nix/store/a0kzab6vzgp0h1x1sj6ywgvgaj4676qp-dbus-1.14.0/share/dbus-1/services</servicedir>
    <includedir>/nix/store/a0kzab6vzgp0h1x1sj6ywgvgaj4676qp-dbus-1.14.0/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/a0kzab6vzgp0h1x1sj6ywgvgaj4676qp-dbus-1.14.0/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/nl9v5h4iwqr87n1cdx3629712nk2myj2-system-path/share/dbus-1/services</servicedir>
    <includedir>/nix/store/nl9v5h4iwqr87n1cdx3629712nk2myj2-system-path/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/nl9v5h4iwqr87n1cdx3629712nk2myj2-system-path/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/7sskwawd3g3qz8ddb7nsy0kp4jz7pq5y-wpa_supplicant-2.10/share/dbus-1/services</servicedir>
    <includedir>/nix/store/7sskwawd3g3qz8ddb7nsy0kp4jz7pq5y-wpa_supplicant-2.10/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/7sskwawd3g3qz8ddb7nsy0kp4jz7pq5y-wpa_supplicant-2.10/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/1c68mg7xl9hgj225js56y7qr7j0m74jw-udisks-2.9.4/share/dbus-1/services</servicedir>
    <includedir>/nix/store/1c68mg7xl9hgj225js56y7qr7j0m74jw-udisks-2.9.4/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/1c68mg7xl9hgj225js56y7qr7j0m74jw-udisks-2.9.4/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/1qz7zzivc586k0vcvh8lvk4fl9pr601f-fwupd-1.8.4/share/dbus-1/services</servicedir>
    <includedir>/nix/store/1qz7zzivc586k0vcvh8lvk4fl9pr601f-fwupd-1.8.4/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/1qz7zzivc586k0vcvh8lvk4fl9pr601f-fwupd-1.8.4/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/9q0wdzykw3f24hr85bdgy2ilk8vngwjb-bluez-5.65/share/dbus-1/services</servicedir>
    <includedir>/nix/store/9q0wdzykw3f24hr85bdgy2ilk8vngwjb-bluez-5.65/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/9q0wdzykw3f24hr85bdgy2ilk8vngwjb-bluez-5.65/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/0b1xj8yvkavy5wskv05dnh9ycgkydpv6-rtkit-0.13/share/dbus-1/services</servicedir>
    <includedir>/nix/store/0b1xj8yvkavy5wskv05dnh9ycgkydpv6-rtkit-0.13/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/0b1xj8yvkavy5wskv05dnh9ycgkydpv6-rtkit-0.13/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/pp867q6b9bjg1xs7lxdfj22svz38a890-polkit-121/share/dbus-1/services</servicedir>
    <includedir>/nix/store/pp867q6b9bjg1xs7lxdfj22svz38a890-polkit-121/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/pp867q6b9bjg1xs7lxdfj22svz38a890-polkit-121/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/2b7a3a10sq82jb3znzb35mxczl14sm9h-gcr-3.41.1/share/dbus-1/services</servicedir>
    <includedir>/nix/store/2b7a3a10sq82jb3znzb35mxczl14sm9h-gcr-3.41.1/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/2b7a3a10sq82jb3znzb35mxczl14sm9h-gcr-3.41.1/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/v4mc0k7z24nzibc3rm9yzdy98ylq99r7-dconf-0.40.0/share/dbus-1/services</servicedir>
    <includedir>/nix/store/v4mc0k7z24nzibc3rm9yzdy98ylq99r7-dconf-0.40.0/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/v4mc0k7z24nzibc3rm9yzdy98ylq99r7-dconf-0.40.0/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/1fyf1sj4yffmmhcwpvjjlm63sw1da23i-xdg-desktop-portal-1.15.0/share/dbus-1/services</servicedir>
    <includedir>/nix/store/1fyf1sj4yffmmhcwpvjjlm63sw1da23i-xdg-desktop-portal-1.15.0/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/1fyf1sj4yffmmhcwpvjjlm63sw1da23i-xdg-desktop-portal-1.15.0/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/avjx7545ki9jvwy0q66s901dzyc4zc25-xdg-desktop-portal-gtk-1.14.0/share/dbus-1/services</servicedir>
    <includedir>/nix/store/avjx7545ki9jvwy0q66s901dzyc4zc25-xdg-desktop-portal-gtk-1.14.0/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/avjx7545ki9jvwy0q66s901dzyc4zc25-xdg-desktop-portal-gtk-1.14.0/share/dbus-1/session.d</includedir>
    <servicedir>/nix/store/s57zd9vjkffczk6fm623f44ghnl07jd5-xdg-desktop-portal-wlr-0.6.0/share/dbus-1/services</servicedir>
    <includedir>/nix/store/s57zd9vjkffczk6fm623f44ghnl07jd5-xdg-desktop-portal-wlr-0.6.0/etc/dbus-1/session.d</includedir>
    <includedir>/nix/store/s57zd9vjkffczk6fm623f44ghnl07jd5-xdg-desktop-portal-wlr-0.6.0/share/dbus-1/session.d</includedir>
</busconfig>
```
It's not something that affects functionality, though, so I can just filter out the errors from my system report if needed

Edit: I decided to just filter it from my log reporting since technically it doesn't have to do with this change, and I have been running dbus-broker for almost a month now, with no apparent issues
