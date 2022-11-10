From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.5 -> 251.7
Date: Thu, 10 Nov 2022 12:42:07 +0000
Message-ID: <199618.c1310224853@nixpkgs.nixlore.dev>
In-Reply-To: <199618@nixpkgs.nixlore.dev>
References: <199618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199618#issuecomment-1310224853
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the double work, but 252 is something that'd need to wait a bit until the 22.11 branch-off has happened.

In systemd < 252 there is a regression that makes expired timers not run after resume from suspend:
https://github.com/systemd/systemd/issues/24984 - `Persistent timer doesn't trigger after missed calendar run`

Fixed with a revert:
https://github.com/systemd/systemd/pull/25083 - `Revert "Fix issue with system time set back`
