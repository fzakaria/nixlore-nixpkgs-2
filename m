From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The protonvpn-cli reconnect service fails on start
Date: Sat, 30 Jul 2022 18:12:32 +0000
Message-ID: <182071.c1200268520@nixpkgs.nixlore.dev>
In-Reply-To: <182071@nixpkgs.nixlore.dev>
References: <182071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182071#issuecomment-1200268520
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So at least I'm able to wrap the `dbus_daemon_reconnector.py` file into a script (which is working) that can be used for the service.

The main issue I'm facing is that this service file is generated when you start a connection with any of the ProtonVPN services (be it CLI or GUI), not during the installation (which would be the preferred course of action). I know on the `protonvpn-nm-lib` code [where this service file is written](https://github.com/ProtonVPN/protonvpn-nm-lib/blob/6a3740fd38cbf21ee98073782b056c653550c568/protonvpn_nm_lib/core/dbus/dbus_reconnect.py#L35), but patching the ExecStart code is not working.
