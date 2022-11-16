From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 04:30:22 +0000
Message-ID: <201441.c1316321506@nixpkgs.nixlore.dev>
In-Reply-To: <201441@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441#issuecomment-1316321506
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have the build working without cycles, but it's still broken. I must've missed something while rebasing our patches.

Attempting to run yields:
```
❯ ./result/bin/fwupdtool --version
Loading…                 [*                                      ]failed to load plugins: Error opening directory “/nix/store/bvv2imm6bcqp2ga104zmc0b102yrqlxk-fwupd-1.8.7-lib/lib/fwupd-1.8.7”: No such file or directory
```

I suspect we need to patch that path since we put plugins in `$out` and not in `lib`.
