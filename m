From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wakeonwlan: init WoWLAN service
Date: Sat, 21 Aug 2021 10:50:23 +0000
Message-ID: <135063.rc693339267@nixpkgs.nixlore.dev>
In-Reply-To: <135063.patch.82f480894b2c@nixpkgs.nixlore.dev>
References: <135063@nixpkgs.nixlore.dev> <135063.patch.82f480894b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135063#discussion_r693339267
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wakeonwlan.nix b/nixos/modules/services/networking/wakeonwlan.nix
> @@ -0,0 +1,62 @@
> [...]
> +              "any"
> +              "disconnect"
> +              "eap-identity-request"
> +              "gtk-rekey-failure"
> +              "magic-packet"
> +              "rfkill-release"
> +            ]);
> +            description = "Wake-On-WiFiLan methods for this interface.";

Note that `iw` supports more methods, I've only added methods that do not need additional parameters :
```
phy <phyname> wowlan enable [any] [disconnect] [magic-packet] [gtk-rekey-failure] [eap-identity-request] [4way-handshake] [rfkill-release] [net-detect [interval <in_msecs> | scan_plans [<interval_secs:iterations>*] <interval_secs>] [delay <in_secs>] [freqs <freq>+] [matches [ssid <ssid>]+]] [active [ssid <ssid>]+|passive] [randomise[=<addr>/<mask>]]] [tcp <config-file>] [patterns [offset1+]<pattern1> ...]
		Enable WoWLAN with the given triggers.
		Each pattern is given as a bytestring with '-' in places where any byte
		may be present, e.g. 00:11:22:-:44 will match 00:11:22:33:44 and
		00:11:22:33:ff:44 etc.
		Offset and pattern should be separated by '+', e.g. 18+43:34:00:12 will match '43:34:00:12' after 18 bytes of offset in Rx packet.
		
		The TCP configuration file contains:
		  source=ip[:port]
		  dest=ip:port@mac
		  data=<hex data packet>
		  data.interval=seconds
		  [wake=<hex packet with masked out bytes indicated by '-'>]
		  [data.seq=len,offset[,start]]
		  [data.tok=len,offset,<token stream>]
		
		Net-detect configuration example:
		 iw phy0 wowlan enable net-detect interval 5000 delay 30 freqs 2412 2422 matches ssid foo ssid bar
```
