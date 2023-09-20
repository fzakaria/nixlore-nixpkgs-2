From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: install from distpack archive
Date: Wed, 20 Sep 2023 12:44:26 +0000
Message-ID: <254497.c1727653073@nixpkgs.nixlore.dev>
In-Reply-To: <254497@nixpkgs.nixlore.dev>
References: <254497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254497#issuecomment-1727653073
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this results in using the native (like arm64) golang binary instead of the system local one when cross-compiling in https://github.com/cri-o/cri-o/pull/7319 resulting in an [exec binary error](https://github.com/cri-o/cri-o/actions/runs/6248088799/job/16961980988?pr=7319). Is there anything we can do to use the `x86_64` golang binary when using

```nix
  crossSystem = {
    config = "aarch64-unknown-linux-gnu";
  };
```
