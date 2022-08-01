From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN 2022-02 RPC Errors
Date: Mon, 01 Aug 2022 19:57:11 +0000
Message-ID: <183295.c1201648789@nixpkgs.nixlore.dev>
In-Reply-To: <183295@nixpkgs.nixlore.dev>
References: <183295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183295#issuecomment-1201648789
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logs don't show anything interesting. Just the following over and over:
```
[2022-08-01 21:50:46.619][mullvad_daemon::management_interface][DEBUG] get_settings
[2022-08-01 21:50:46.622][mullvad_daemon::management_interface][DEBUG] get_settings
[2022-08-01 21:50:46.645][mullvad_daemon::management_interface][DEBUG] get_tunnel_state
[2022-08-01 21:50:46.649][mullvad_daemon::management_interface][DEBUG] get_tunnel_state
```

I killed all processes connected to mullvad, installed the new version and removed `/etc/mullvad-vpn/settings.json`.
When I then launch mullvad again, the mentioned issues persist.

`mullvad relay get` outputs this:

```
RPC failed: Internal: failed to decode Protobuf message: LocalProxySettings.port: BridgeSettings.r#type: Settings.bridge_settings: invalid wire type: LengthDelimited (expected Varint)
```
