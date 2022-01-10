From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_x265:_3.4_=E2=86=92_3.5?=
Date: Mon, 10 Jan 2022 22:50:28 +0000
Message-ID: <154347.c1009423737@nixpkgs.nixlore.dev>
In-Reply-To: <154347@nixpkgs.nixlore.dev>
References: <154347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154347#issuecomment-1009423737
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outputs sizes comparison

```shell
# V3.5 shared lib (8+10+12 bits) and CLI and shared HDR10+ lib
$ nix path-info -sSh /nix/store/xvcw5hw5h77r7ycjwmy7nivk484s2f5z-x265-3.5
/nix/store/xvcw5hw5h77r7ycjwmy7nivk484s2f5z-x265-3.5      20.7M   58.3M
# V3.5 headers and pkgconfig
$ nix path-info -sSh /nix/store/l989a0vjwwywgs6ryxxmbw7h7rxaya8p-x265-3.5-dev
/nix/store/l989a0vjwwywgs6ryxxmbw7h7rxaya8p-x265-3.5-dev         109.4K   58.4M
```

```shell
# V3.4 shared lib and CLI without HDR10+ lib
$ nix path-info -sSh /nix/store/54klpxlyhq41d64ylfpmywhxrc13z6k7-x265-3.4
/nix/store/54klpxlyhq41d64ylfpmywhxrc13z6k7-x265-3.4      20.6M   58.2M
# plus static 10bits lib and static HDR10 and duplicated headers
$ nix path-info -sSh /nix/store/y7vipkdwgmj0c3r2fgw87kvf3118p9df-libx265-10-3.4/
/nix/store/y7vipkdwgmj0c3r2fgw87kvf3118p9df-libx265-10-3.4         9.1M    9.1M
# plus static 12bits lib and duplicated headers
$ nix path-info -sSh /nix/store/7nc5jhi6jp33bxg52v48hz31z6dx7d2c-libx265-12-3.4/
/nix/store/7nc5jhi6jp33bxg52v48hz31z6dx7d2c-libx265-12-3.4         9.0M    9.0M
```
