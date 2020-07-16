From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdesu: provide a script in bin and look for daemon first in /run/wrappers/bin
Date: Thu, 16 Jul 2020 21:54:34 +0000
Message-ID: <93306.c659695654@nixpkgs.nixlore.dev>
In-Reply-To: <93306@nixpkgs.nixlore.dev>
References: <93306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93306#issuecomment-659695654
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One still has to add something like the following in the system configuration in order to be able to use the `kdesu` daemon.

``` nix
  security.wrappers.kdesud = {
    source = "${pkgs.kdesu}/libexec/kf5/kdesud";
    setgid = true;
  };
```
