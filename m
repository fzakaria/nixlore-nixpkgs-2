From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Tue, 28 Sep 2021 20:37:53 +0000
Message-ID: <137870.c929606838@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#issuecomment-929606838
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going by ofborg, it seems like this would break `stdenv`:

```
building '/nix/store/7h383zwwz8k5vjr52qc0j1yjcqc39pig-bootstrap-stage3-stdenv-darwin.drv'...
output '/nix/store/jswbz9pynnfcn96p3j2q70j0x3s128nf-bootstrap-stage3-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/dhkh15znvls5s4rnqk71pcmrrs95r7x9-libiconv-50
```

Either the restriction needs loosening (and I'm not sure how), or we need a `libxml2Minimal` to use in stdenv bootstrap, or we should go with an alternate approach like selectively disabling the Beautiful Soup XML encoding tests on Darwin.
