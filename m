From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: enable debug info
Date: Sun, 26 Dec 2021 10:00:05 +0000
Message-ID: <146961.c1001142216@nixpkgs.nixlore.dev>
In-Reply-To: <146961@nixpkgs.nixlore.dev>
References: <146961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146961#issuecomment-1001142216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocks the `nixos-unstable` channel now.

The 2G limit is only crossed on aarch64-linux.  Stats from the previous master build (successful):
```
$ nix path-info -s ./result ./result-ga ./result-debug
/nix/store/fjashkx22bw4zrl9phl91acw6jgn43i6-qemu-6.1.0           1068005248
/nix/store/9spayjr081j7jlvvdassypsv0a6dk3yw-qemu-6.1.0-ga            655960
```
and the current build:
```
$ nix path-info -s ./result ./result-ga ./result-debug
/nix/store/fw893ccw8rnnfg066l2b91ypd63wx58v-qemu-6.1.0           1122797000
/nix/store/051rn39nhw9ayqh7sfx8yavysfmb113r-qemu-6.1.0-ga            776864
/nix/store/cq8cj8jd3x96kyhy2gq9f6r7xrss4yf3-qemu-6.1.0-debug     1114494472
```
