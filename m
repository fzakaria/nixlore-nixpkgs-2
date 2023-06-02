From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timesyncd doesn't seem to sync if the clock is too far off (DNSSEC?) - thus breaking all DNS
Date: Fri, 02 Jun 2023 08:21:29 +0000
Message-ID: <174173.c1573347983@nixpkgs.nixlore.dev>
In-Reply-To: <174173@nixpkgs.nixlore.dev>
References: <174173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174173#issuecomment-1573347983
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this on a Raspberry Pi 3B. I'm using systemd-networkd including systemd-resolved. At some point DNS started failing, and I noticed the system clock was out of sync by about 4 hours and not synchronizing anymore. The log of systemd-resolved was full of DNSSEC `signature-expired`s:

```
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question pool.ntp.org IN SOA: signature-expired
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question NIXos.pool.ntp.org IN DS: signature-expired
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question NIXos.pool.ntp.org IN SOA: signature-expired
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question pool.ntp.org IN SOA: signature-expired
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question NIXos.pool.ntp.org IN DS: signature-expired
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question NIXos.pool.ntp.org IN SOA: signature-expired
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question 1.NIXos.pool.ntp.org IN DS: signature-expired
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question 1.NIXos.pool.ntp.org IN SOA: signature-expired
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question 1.nixos.pool.ntp.org IN AAAA: signature-expired
Jun 01 16:31:10 obsidian systemd-resolved[655]: [🡕] DNSSEC validation failed for question 1.nixos.pool.ntp.org IN A: signature-expired
```

I'm not sure what changed, because I was able to install NixOS just fine. It also was offline before for some time without this problem happening (as far as I noticed at least), and it started happening after it was online for some time without break.

Also, the systemd-native workaround should be working on NixOS as well, I can't find anything that indicates a non-standard setup that might overwrite tha workaround.
Checking `systemctl cat systemd-timesyncd` is the standard original systemd unit file that includes the relevant `Environment=` line and as far as I can see it isn't overridden. I also checked `/proc/[PID of the systemd-timesyncd process]/environ` and it includes `SYSTEMD_NSS_RESOLVE_VALIDATE=0`.

For now, I worked around the issue by specifying my NTP servers by IP (I used the ones by the [German PTB](https://www.ptb.de/cms/ptb/fachabteilungen/abtq/gruppe-q4/ref-q42/zeitsynchronisation-von-rechnern-mit-hilfe-des-network-time-protocol-ntp.html)).
