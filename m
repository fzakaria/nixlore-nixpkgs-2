From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add ipset runtime dependency
Date: Mon, 07 Nov 2022 17:29:45 +0000
Message-ID: <176520.c1305951270@nixpkgs.nixlore.dev>
In-Reply-To: <176520@nixpkgs.nixlore.dev>
References: <176520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176520#issuecomment-1305951270
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone finds this thread looking for a temporary fix, this is what I'm using to make it work.
I disabled the host firewall on my k3s machine since it sounds like compatibility is not well tested yet.
```
networking.firewall.enable = false;
systemd.services.k3s.path = [ pkgs.ipset ];
```
