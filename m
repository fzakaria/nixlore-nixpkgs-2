From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn-GUI fails to connect
Date: Fri, 10 Jun 2022 08:08:20 +0000
Message-ID: <128114.c1152092570@nixpkgs.nixlore.dev>
In-Reply-To: <128114@nixpkgs.nixlore.dev>
References: <128114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128114#issuecomment-1152092570
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have trouble using the Proton VPN GUI client. @WolfangAukang do you happen to have NetworkManager configured on your system? For some reason Proton VPN fails on my machine to connect.

I get this error in the log files:
```console
Support for given configuration is not implemented
Traceback (most recent call last):
  File "/nix/store/7wjnygr4ym3k4285gi1q295acm2p4agp-protonvpn-gui-1.9.0/lib/python3.9/site-packages/protonvpn_gui/view_model/dashboard.py", line 352, in connect
    server = protonvpn.setup_connection(
  File "/nix/store/bsysrcgk5qa1w84pypazbrc97jlc0idn-python3.9-protonvpn-nm-lib-3.10.0/lib/python3.9/site-packages/protonvpn_nm_lib/api.py", line 158, in setup_connection
    self._env.connection_backend.setup(**data)
  File "/nix/store/bsysrcgk5qa1w84pypazbrc97jlc0idn-python3.9-protonvpn-nm-lib-3.10.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/connection_backend/nm_client/nm_client.py", line 51, in setup
    connection, protocol_implementation = NMPlugin.import_vpn_config(
  File "/nix/store/bsysrcgk5qa1w84pypazbrc97jlc0idn-python3.9-protonvpn-nm-lib-3.10.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/connection_backend/nm_client/plugin/nm_plugin.py", line 31, in import_vpn_config
    raise NotImplementedError(
NotImplementedError: Support for given configuration is not implemented
```
Sounds more like some misconfiguration on my machine than anything else. I installed from `github:NixOS/nixpkgs/nixpkgs-unstable`.

I configured my system's networking like this:
```nix
networking.hostId = "<id>";
networking.interfaces.enp3s0.useDHCP = true;
networking.useDHCP = mkForce true;
```
