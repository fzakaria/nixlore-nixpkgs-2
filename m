From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: cloud connection issues
Date: Fri, 18 Jun 2021 16:21:03 +0000
Message-ID: <127375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127375
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes on making netdata cloud work. /cc @leotaku @Izorkin (others?)

- to register the node with the script, I had to run have the netdata package in my path. I suppose that's to be expected :)
- the script didn't have access to `openssl` so I had to run it under a nix-shell that provided it
- after claiming, the script tried to run netdatacli to restart it but it was looking for it under sbin
- after restarting netdata, CPU spiked to 100%. After some searching, it turns out that netdata logs to /var/log/netdata and the permissions on the cloud private key were incorrect.
- netdatacli can't connect to the service, it seems to not know where to connect

action items, I think:
- [ ] patch claim script so that it finds openssl and netdatacli
- [ ] patch netdatacli so it uses the right socket
- [ ] make sure `/var/lib/netdata/cloud.d/private.pem` is readable by netdata
- [ ] make netdata log to journalctl via stdout/stderr instead of /var/log

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127375
