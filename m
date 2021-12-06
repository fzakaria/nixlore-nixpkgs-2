From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Shell returns arm64 processor architecture on M1 Mac
Date: Mon, 06 Dec 2021 11:15:40 +0000
Message-ID: <147914.c986678860@nixpkgs.nixlore.dev>
In-Reply-To: <147914@nixpkgs.nixlore.dev>
References: <147914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147914#issuecomment-986678860
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, @autc04 you're right, if I try the `uname` provided by [Homebrew]() returns `arm`:
```
 > uname -m
arm64
 > uname -p 
arm
 > /opt/homebrew//Cellar/coreutils/9.0/bin/guname -m
arm64
 > /opt/homebrew//Cellar/coreutils/9.0/bin/guname -p
arm64
```
So this might actually be an issue with `coreutils` from GNU. I'll take a look at their bugs list.
