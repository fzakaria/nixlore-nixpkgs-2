From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Sun, 21 Mar 2021 22:35:27 +0000
Message-ID: <117102.c803672076@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-803672076
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it not possible to fix the systemd units in the package with substitution? 

Yes, and as pointed out in the message, I will basically undo that commit when fixing the package properly - it was just to make it easy for people to test out without having to do any (re)compiling.

> Also, why doesn't the substitution that CMake does on the units not work https://github.com/KDE/plasma-workspace/blob/master/ksmserver/plasma-restoresession.service.in#L8?

We have `qdbus` in `qttools` while the cmake scripts point at `qtbase`.
