From: "Rayzeq" <Rayzeq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs: Can't connect to a WEP network: failure to add network: invalid message format
Date: Tue, 04 Jul 2023 20:45:47 +0000
Message-ID: <177501.c1620727447@nixpkgs.nixlore.dev>
In-Reply-To: <177501@nixpkgs.nixlore.dev>
References: <177501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177501#issuecomment-1620727447
X-GitHub-Login: Rayzeq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My home network is using WEP, which means I can't even install NixOS because it needs an internet connection. I still managed to install it by using my phone's hotspot (using WPA).

After successfully installing NixOS, I applied the suggested fix to connect to my home network. It didn't solved my issue but I now have a different error. When attempting to connect, it loads for some time, and then I get the message `IP configuration was unavailable`.

I think my issue is related to this one because:
 - I can still connect to my phone's hotspot, which means the issue comes from the fact that my home network is using WEP
 - I can connect to my home network with my other computer on Ubuntu, which means the issue don't come from my network

In an attempt to resolve the issue, I manually configured the network settings by specifying the IP address, netmask, and gateway. Although the connection was established successfully, I am still unable to access the internet.

Here are some relevant logs from journalctl (I replaced the BSSID of my router with a random one):
```
juil. 04 20:16:17 nixos systemd[1]: Starting Name Service Cache Daemon (nsncd)...
juil. 04 20:16:17 nixos nsncd[2663]: Jul 04 20:16:17.252 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
juil. 04 20:16:17 nixos systemd[1]: Started Name Service Cache Daemon (nsncd).
juil. 04 20:16:17 nixos systemd[1]: Reached target Host and Network Name Lookups.
juil. 04 20:16:17 nixos systemd[1]: Reached target User and Group Name Lookups.
juil. 04 20:17:12 nixos wpa_supplicant[910]: wlp2s0: SME: Trying to authenticate with 2c:b4:b2:a3:ab:76 (SSID='freebox_WIEVZP' freq=2412 MHz)
juil. 04 20:17:12 nixos kernel: wlp2s0: authenticate with 2c:b4:b2:a3:ab:76
juil. 04 20:17:12 nixos kernel: wlp2s0: 80 MHz not supported, disabling VHT
juil. 04 20:17:12 nixos wpa_supplicant[910]: nl80211: kernel reports: key not allowed
juil. 04 20:17:12 nixos kernel: wlp2s0: send auth to 2c:b4:b2:a3:ab:76 (try 1/3)
juil. 04 20:17:12 nixos wpa_supplicant[910]: wlp2s0: Trying to associate with 2c:b4:b2:a3:ab:76 (SSID='freebox_WIEVZP' freq=2412 MHz)
juil. 04 20:17:12 nixos kernel: wlp2s0: authenticated
juil. 04 20:17:12 nixos kernel: rtl8188ee 0000:02:00.0 wlp2s0: disabling HT/VHT/HE due to WEP/TKIP use
juil. 04 20:17:12 nixos kernel: wlp2s0: 80 MHz not supported, disabling VHT
juil. 04 20:17:12 nixos kernel: wlp2s0: associate with 2c:b4:b2:a3:ab:76 (try 1/3)
juil. 04 20:17:12 nixos kernel: wlp2s0: RX AssocResp from 2c:b4:b2:a3:ab:76 (capab=0x411 status=0 aid=3)
juil. 04 20:17:12 nixos kernel: wlp2s0: associated
juil. 04 20:17:12 nixos kernel: IPv6: ADDRCONF(NETDEV_CHANGE): wlp2s0: link becomes ready
juil. 04 20:17:12 nixos wpa_supplicant[910]: wlp2s0: Associated with 2c:b4:b2:a3:ab:76
juil. 04 20:17:12 nixos wpa_supplicant[910]: wlp2s0: CTRL-EVENT-CONNECTED - Connection to 2c:b4:b2:a3:ab:76 completed [id=0 id_str=]
juil. 04 20:17:12 nixos wpa_supplicant[910]: bgscan simple: Failed to enable signal strength monitoring
juil. 04 20:17:12 nixos wpa_supplicant[910]: wlp2s0: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
juil. 04 20:17:12 nixos systemd[1]: Stopped target Host and Network Name Lookups.
juil. 04 20:17:12 nixos systemd[1]: Stopping Host and Network Name Lookups...
juil. 04 20:17:12 nixos systemd[1]: Stopped target User and Group Name Lookups.
juil. 04 20:17:12 nixos systemd[1]: Stopping User and Group Name Lookups...
juil. 04 20:17:12 nixos systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
juil. 04 20:17:12 nixos systemd[1]: nscd.service: Deactivated successfully.
juil. 04 20:17:12 nixos systemd[1]: Stopped Name Service Cache Daemon (nsncd).
juil. 04 20:17:12 nixos systemd[1]: nscd.service: Consumed 39ms CPU time, received 0B IP traffic, sent 5.6K IP traffic.
juil. 04 20:17:12 nixos systemd[1]: Starting Name Service Cache Daemon (nsncd)...
juil. 04 20:17:12 nixos nsncd[2734]: Jul 04 20:17:12.455 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
juil. 04 20:17:12 nixos systemd[1]: Started Name Service Cache Daemon (nsncd).
juil. 04 20:17:12 nixos systemd[1]: Reached target Host and Network Name Lookups.
juil. 04 20:17:12 nixos systemd[1]: Reached target User and Group Name Lookups.
juil. 04 20:17:19 nixos plasmashell[1146]: file:///nix/store/4xazk3b6hhg00aml7w0mb253fznyf95f-plasma-framework-5.106.0-bin/lib/qt-5.15.9/qml/org/kde/plasma/extras/PlaceholderMessage.qml:238:5: QML Heading: Binding loop detected for property "verticalAlignment"
juil. 04 20:17:31 nixos plasmashell[1146]: file:///nix/store/4xazk3b6hhg00aml7w0mb253fznyf95f-plasma-framework-5.106.0-bin/lib/qt-5.15.9/qml/org/kde/plasma/extras/PlaceholderMessage.qml:238:5: QML Heading: Binding loop detected for property "verticalAlignment"
juil. 04 20:17:57 nixos kernel: wlp2s0: deauthenticating from 2c:b4:b2:a3:ab:76 by local choice (Reason: 3=DEAUTH_LEAVING)
juil. 04 20:17:57 nixos wpa_supplicant[910]: wlp2s0: CTRL-EVENT-DISCONNECTED bssid=2c:b4:b2:a3:ab:76 reason=3 locally_generated=1
juil. 04 20:17:57 nixos plasmashell[1146]: Could not find the Plasmoid for Plasma::FrameSvgItem(0x150d3f0) QQmlContext(0x221c070) QUrl("file:///nix/store/vwbf3kwaxkbzf0symrmazfvz9yxjz3ca-plasma-workspace-5.27.6/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml")
juil. 04 20:17:57 nixos plasmashell[1146]: Could not find the Plasmoid for Plasma::FrameSvgItem(0x150d3f0) QQmlContext(0x221c070) QUrl("file:///nix/store/vwbf3kwaxkbzf0symrmazfvz9yxjz3ca-plasma-workspace-5.27.6/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml")
juil. 04 20:17:57 nixos plasmashell[1146]: Could not find the Plasmoid for Plasma::FrameSvgItem(0x2bda960) QQmlContext(0x221c070) QUrl("file:///nix/store/vwbf3kwaxkbzf0symrmazfvz9yxjz3ca-plasma-workspace-5.27.6/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml")
juil. 04 20:17:57 nixos plasmashell[1146]: Could not find the Plasmoid for Plasma::FrameSvgItem(0x2bda960) QQmlContext(0x221c070) QUrl("file:///nix/store/vwbf3kwaxkbzf0symrmazfvz9yxjz3ca-plasma-workspace-5.27.6/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml")
juil. 04 20:17:58 nixos NetworkManager[836]: <warn>  [1688494678.2058] device (wlp2s0): Activation: failed for connection 'freebox_WIEVZP'
juil. 04 20:17:58 nixos systemd[1]: Stopped target Host and Network Name Lookups.
juil. 04 20:17:58 nixos systemd[1]: Stopping Host and Network Name Lookups...
juil. 04 20:17:58 nixos systemd[1]: Stopped target User and Group Name Lookups.
juil. 04 20:17:58 nixos systemd[1]: Stopping User and Group Name Lookups...
juil. 04 20:17:58 nixos systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
juil. 04 20:17:58 nixos systemd[1]: nscd.service: Deactivated successfully.
juil. 04 20:17:58 nixos systemd[1]: Stopped Name Service Cache Daemon (nsncd).
juil. 04 20:17:58 nixos systemd[1]: Starting Name Service Cache Daemon (nsncd)...
juil. 04 20:17:58 nixos nsncd[2797]: Jul 04 20:17:58.265 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
juil. 04 20:17:58 nixos systemd[1]: Started Name Service Cache Daemon (nsncd).
juil. 04 20:17:58 nixos systemd[1]: Reached target Host and Network Name Lookups.
juil. 04 20:17:58 nixos systemd[1]: Reached target User and Group Name Lookups.
```
