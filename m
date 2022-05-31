From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder refusing to update
Date: Tue, 31 May 2022 15:03:17 +0000
Message-ID: <175611.c1142253880@nixpkgs.nixlore.dev>
In-Reply-To: <175611@nixpkgs.nixlore.dev>
References: <175611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175611#issuecomment-1142253880
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is it with those length checks anyway? What are you trying to port? I think we can just rely on that last `return` statement.
```
>>> "" < "250.4"
True
>>> "246" < "250.4"
True
>>> "246.1" < "250.4"
True
>>> "246.99" < "250.4"
True
False
>>> "250.3" < "250.4"
True
>>> "250.5" < "250.4"
False
```
