From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seatd: honor systemdSupport attr
Date: Mon, 28 Mar 2022 07:24:03 +0000
Message-ID: <160967.c1080291148@nixpkgs.nixlore.dev>
In-Reply-To: <160967@nixpkgs.nixlore.dev>
References: <160967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160967#issuecomment-1080291148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we need to make the bin output depended on systemd but I think this is a bug because `result-bin/bin/seatd` and `result-bin/bin/seatd-launch` are not build.

I'm unable to reproduce @ofborg's problem.

When I check out 89cc858de3b8e58c5a3f75ec177d43e4f92797ea and run `nix-build . -A seatd` I get:

```
$ tree /nix/store/l020sd4vwsjx71m0hdxb6m0sjrdpy95d-seatd-0.6.4-bin
/nix/store/l020sd4vwsjx71m0hdxb6m0sjrdpy95d-seatd-0.6.4-bin
`-- bin
    |-- seatd
    `-- seatd-launch

1 directory, 2 files
```

I think this might be an @ofborg bug.  @Grahamc, is there some way for me to get the exact git commit-hash and exact `nix-build` command line that was used in a build?  I clicked the "View more details on OfBorg" but couldn't find these anywhere.
