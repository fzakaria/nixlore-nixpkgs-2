From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-loki: 2.2.1 -> 2.3.0
Date: Sat, 07 Aug 2021 22:39:44 +0000
Message-ID: <133011.r724849597@nixpkgs.nixlore.dev>
In-Reply-To: <133011@nixpkgs.nixlore.dev>
References: <133011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133011#pullrequestreview-724849597
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`2.3.0` requires go 1.16, once it's unpinned in top-level it'll build. `io/fs` was only introduced in go 1.16

Additionally promtail moved from `cmd/promtail` to `clients/cmd/promtail`. That also needs to be reflected in this bump.

It also seems that version output is a bit subpar now (perhaps due to the recent changes to buildGoModule?). Would be nice to get that fixed too :)
```
loki, version  (branch: , revision: )
  build user:       
  build date:       
  go version:       go1.16.7
  platform:         linux/amd64
```

Forgot to add, I didn't actually test if everything works with those changes, just made sure it builds and looked at what `loki version` returns.
