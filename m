From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conform: init at 0.1.0-alpha.25
Date: Wed, 01 Jun 2022 16:51:49 +0000
Message-ID: <175771.r992291975@nixpkgs.nixlore.dev>
In-Reply-To: <175771@nixpkgs.nixlore.dev>
References: <175771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175771#pullrequestreview-992291975
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some small changes, also consider adding the following for a smaller binary and so `conform version` works

```
  ldflags = [
    "-s"
    "-w"
    "-X github.com/talos-systems/conform/internal/version.Tag=v${version}"
  ];
```

**NOTE:** this must stay as `talos-systems` not `siderolabs` until they change this in the go.mod https://github.com/siderolabs/conform/blob/master/go.mod#L1

It's a shame conform's development has stalled
