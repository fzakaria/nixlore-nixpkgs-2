From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-gtk: fixup build on darwin
Date: Mon, 09 May 2022 12:30:00 +0000
Message-ID: <172138.c1121037375@nixpkgs.nixlore.dev>
In-Reply-To: <172138@nixpkgs.nixlore.dev>
References: <172138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172138#issuecomment-1121037375
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`transmission-cli` in the same package seems to be adding the torrent correctly (note that a torrent file was saved to the application data directory, which didn't happen from the GUI):

```
> /nix/store/636by7gjmq7r1q22hm8281awvgbg93if-transmission-3.00/bin/transmission-cli -w /Users/uri/Downloads/ 'magnet:?xt=urn:btih:9b4c1489bfccd8205d152345f7a8aad52d9a1f57&dn=archlinux-2022.05.01-x86_64.iso'
transmission-cli 3.00 (0)
[2022-05-09 22:28:09.026] Transmission 3.00 (0) started
[2022-05-09 22:28:09.027] RPC Server: Adding address to whitelist: 127.0.0.1
[2022-05-09 22:28:09.027] RPC Server: Adding address to whitelist: ::1
[2022-05-09 22:28:09.027] DHT: Generating new id
[2022-05-09 22:28:09.079] Saved "/Users/uri/Library/Application Support/transmission/Torrents/9b4c1489bfccd8205d152345f7a8aad52d9a1f57.torrent"
[2022-05-09 22:28:09.359] Port Forwarding (NAT-PMP): initnatpmp succeeded (0)
[2022-05-09 22:28:09.359] Port Forwarding (NAT-PMP): sendpublicaddressrequest succeeded (2)
[2022-05-09 22:28:17.365] Port Forwarding: State changed from "Not forwarded" to "Starting"
[2022-05-09 22:28:17.865] Port Forwarding (NAT-PMP): readnatpmpresponseorretry succeeded (0)
[2022-05-09 22:28:17.865] Port Forwarding (NAT-PMP): Found public address "203.132.93.124"
[2022-05-09 22:28:17.865] Port Forwarding (NAT-PMP): sendnewportmappingrequest succeeded (12)
[2022-05-09 22:28:18.198] Port Forwarding (NAT-PMP): readnatpmpresponseorretry succeeded (0)
[2022-05-09 22:28:18.198] Port Forwarding (NAT-PMP): Port 51413 forwarded successfully
[2022-05-09 22:28:18.198] Port Forwarding: State changed from "Starting" to "Forwarded"
Progress: 0.0%, dl from 0 of 0 peers (0 kB/s), ul to 0 (0 kB/s) [None]
```
