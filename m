From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: 6.0.13 -> 7.0.0
Date: Sat, 22 Jul 2023 04:30:27 +0000
Message-ID: <244299.r1542038742@nixpkgs.nixlore.dev>
In-Reply-To: <244299@nixpkgs.nixlore.dev>
References: <244299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244299#pullrequestreview-1542038742
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with
```fish
> nix shell github:erdnaxe/nixpkgs/suricata7#suricata
> suricata -r ~/Downloads/data.pcap
Error: conf-yaml-loader: failed to open file: /etc/suricata//suricata.yaml: No such file or directory
> suricata -c suricata.yaml -r data.pcap
> ls -l eve.json
-rw-r--r-- 1 tobim users 548,647,703 Jul 22 06:23 eve.json
```
The produced data looks fine.
Failing to start without a config file in `/etc` is not nice, but technically an upstream bug that should not block this update.

Reviewed-by: tobim <tobim@users.noreply.github.com>
