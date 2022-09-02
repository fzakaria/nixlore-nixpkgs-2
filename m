From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nspawn containers: doc recommends option (wantedBy) that doesn't work
Date: Fri, 02 Sep 2022 19:35:43 +0000
Message-ID: <189499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189499
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[systemd.nspawn.<name>.wantedBy](https://search.nixos.org/options?channel=22.05&show=systemd.nspawn.%3Cname%3E.wantedBy&from=0&size=50&sort=relevance&type=packages&query=nspawn) recommends setting it to `[ "multi-user.target" ]` to make the container be launched automatically.

It doesn't work, at least on my machine.

However, setting
`systemd.targets.machines.wants = [ "systemd-nspawn@ubuntu.service" ];`
does work. I don't remember how/where I found this solution.

@ck3d @ElvishJerricco @devplayer0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189499
