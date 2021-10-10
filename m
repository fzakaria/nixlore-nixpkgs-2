From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.14.6 -> 1.18.1
Date: Sun, 10 Oct 2021 01:08:45 +0000
Message-ID: <141148.c939385577@nixpkgs.nixlore.dev>
In-Reply-To: <141148@nixpkgs.nixlore.dev>
References: <141148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141148#issuecomment-939385577
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular:

```
# tailscale.com/metrics
metrics/fds_linux.go:68:7: undefined: unsafe.Slice
metrics/fds_linux.go:79:9: undefined: unsafe.Slice
note: module requires Go 1.17
```

unsafe.Slice was added in Go 1.17, whereas the latest we can currently build with in nixpkgs is Go 1.16.
