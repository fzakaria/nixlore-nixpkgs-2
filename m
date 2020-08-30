From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: fix hash mismatch
Date: Sun, 30 Aug 2020 22:51:46 +0000
Message-ID: <96700.c683480764@nixpkgs.nixlore.dev>
In-Reply-To: <96700@nixpkgs.nixlore.dev>
References: <96700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96700#issuecomment-683480764
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, odd. I'm getting:

```
 $ git rev-parse HEAD
6716867eb3e763818000eab04f378b86cadc2894
 $ nix-build  -A packer.src
these derivations will be built:
  /nix/store/7jq9z16s2v5lyg6vw447jx6z8bhm1cci-source.drv
building '/nix/store/7jq9z16s2v5lyg6vw447jx6z8bhm1cci-source.drv'...

trying https://github.com/hashicorp/packer/archive/v1.6.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124  100   124    0     0    417      0 --:--:-- --:--:-- --:--:--   416
100 16.5M    0 16.5M    0     0  4748k      0 --:--:--  0:00:03 --:--:-- 5750k
unpacking source archive /build/v1.6.2.tar.gz
hash mismatch in fixed-output derivation '/nix/store/1x9w8wf4qfgf2xnmafjmqd2mshzk47hr-source':
  wanted: sha256:104jw2jcshzds74d7m4yqn6mbk7lgps6qnqmp6h395b1mdyjhink
  got:    sha256:0kr9whv3s0f8866yjmwg311j3kcj29bp5xwpnv43ama4m1mq3bm7
error: build of '/nix/store/7jq9z16s2v5lyg6vw447jx6z8bhm1cci-source.drv' failed

```
