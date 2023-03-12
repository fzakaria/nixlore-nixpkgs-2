From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.24-unstable-2022-11-24 -> 1.24-unstable-2023-03-02
Date: Sun, 12 Mar 2023 20:23:35 +0000
Message-ID: <220741.c1465291415@nixpkgs.nixlore.dev>
In-Reply-To: <220741@nixpkgs.nixlore.dev>
References: <220741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220741#issuecomment-1465291415
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, no backport is needed.

pahole 1.24 works with binutils 2.39, and it can build 6.3-rc1 without error. The problem was because we upgraded to a non-release pahole in the first place, and that latest commit fixes it -- I don't know why 6.3-rc1 is worse than 6.2 in this regard but that was just a bug in the new binutils 2.40 unspecified types handling.
