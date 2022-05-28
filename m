From: "daanrs" <daanrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn 3.11.1 couldn't find acceptable executables for nmcli
Date: Sat, 28 May 2022 15:53:53 +0000
Message-ID: <172831.c1140287872@nixpkgs.nixlore.dev>
In-Reply-To: <172831@nixpkgs.nixlore.dev>
References: <172831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172831#issuecomment-1140287872
X-GitHub-Login: daanrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can now successfully run protonvpn-cli! But I get an error when trying to connect to a server. I'm not sure if this is a nixpkgs  or upstream error though.

When trying to connect I get
```
➜  ~ protonvpn-cli c -f
Setting up ProtonVPN.

An unknown error has occured. Please ensure that you have internet connectivity.
If the issue persists, please contact support.
```
If I look at the logs then it says 
```
-------------------------------------------------

-----------	Initialized protonvpn-cli	-----------

-------------------------------------------------
2022-05-28 15:38:02,155 — cli.py — INFO — __init__:29 — ProtonVPN CLI v3.11.1 (protonvpn-nm-lib v3.9.0; proton-client v0.7.1)
2022-05-28 15:38:02,159 — cli.py — INFO — __init__:64 — CLI command: Namespace(command='c', version=False, help=False, get_logs=False)
2022-05-28 15:38:02,159 — cli.py — INFO — connect:128 — Options: Namespace(servername=None, fastest=True, random=False, cc=None, sc=False, p2p=False, tor=False, protocol=None, help=False)
2022-05-28 15:38:02,983 — cli_wrapper.py — ERROR — connect:379 — Support for given configuration is not implemented
Traceback (most recent call last):
  File "/nix/store/4nnpyw3jmicjazjqwv78kb3bwk06xa13-protonvpn-cli-3.11.1/lib/python3.9/site-packages/protonvpn_cli/cli_wrapper.py", line 277, in connect
    self.protonvpn.setup_connection(
  File "/nix/store/pzldg2m4yxg39bkzh3yq87fw62n7cvfp-python3.9-protonvpn-nm-lib-3.9.0/lib/python3.9/site-packages/protonvpn_nm_lib/api.py", line 158, in setup_connection
    self._env.connection_backend.setup(**data)
  File "/nix/store/pzldg2m4yxg39bkzh3yq87fw62n7cvfp-python3.9-protonvpn-nm-lib-3.9.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/connection_backend/nm_client/nm_client.py", line 51, in setup
    connection, protocol_implementation = NMPlugin.import_vpn_config(
  File "/nix/store/pzldg2m4yxg39bkzh3yq87fw62n7cvfp-python3.9-protonvpn-nm-lib-3.9.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/connection_backend/nm_client/plugin/nm_plugin.py", line 31, in import_vpn_config
    raise NotImplementedError(
NotImplementedError: Support for given configuration is not implemented
```
Listing my config settings works fine:
```
➜  ~ protonvpn-cli config -l

ProtonVPN User Settings
---------------------------
Default Protocol:	OpenVPN (UDP)
Kill Switch:		Off
Netshield:		Disabled
DNS:			Automatic
Alternative Routing:	Enabled
VPN Accelerator:	Enabled
Moderate NAT:		Off
Non Standard Ports:	Off
```
but if I try to reset it to default I get the following
```
➜  ~ protonvpn-cli config -d

Are you sure you want to restore to default configurations? [y/N]: y
Restoring default ProtonVPN configurations...

org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.NetworkManager was not provided by any .service files
```

I don't know if this is related or should be a seperate issue or something
