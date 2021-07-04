From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest: 5.12.12 -> 5.13
Date: Sun, 04 Jul 2021 21:51:19 +0000
Message-ID: <128785.c873669211@nixpkgs.nixlore.dev>
In-Reply-To: <128785@nixpkgs.nixlore.dev>
References: <128785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128785#issuecomment-873669211
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warnings should be for definite issues that users can resolve.  A warning that users can't do anything about -- "this _might_ be a problem" -- will teach users to ignore warnings and lead to [alert fatigue](https://en.wikipedia.org/wiki/Alarm_fatigue).

`linux_latest`, by longstanding convention as well as common sense, refers to the latest version of the Linux kernel.  It should be updated as soon as a new kernel is available in Nixpkgs, which should be as soon as possible after Linus releases it.  It is a mechanism that allows users to opt into a bleeding edge kernel version, where they presumably have some compelling need for it.  Obviously, downstreams might not be up to date with it yet, but we shouldn't hold up linux_latest for that.  Similarly, holding it up because we need to do the work of checking every out of tree module, including morally ambiguous ones like Nvidia, dilutes the meaning of "latest" and creates a very reasonable justification for a future linux_latest_latest, for people who don't want the actual latest kernel, not whatever version we've arbitrarily decided is good enough for Nixpkgs to pretend is the latest.
