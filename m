From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Electron: Ozone/Wayland broken with wlroots 0.15
Date: Sun, 23 Jan 2022 20:56:21 +0000
Message-ID: <156352.c1019565427@nixpkgs.nixlore.dev>
In-Reply-To: <156352@nixpkgs.nixlore.dev>
References: <156352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156352#issuecomment-1019565427
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Synthetica9 for tracking this via an issue.

Electron 17 should be fine (at least once it's released at the beginning of next month) and we've requested a backport of the fixes to Electron version 16 here: https://github.com/electron/electron/issues/32487
I've helped cherry-picking the patches but I cannot test the result: https://github.com/electron/electron/issues/32487#issuecomment-1018848455
If someone has time and motivation that should be the best place to address this (since we cannot easily patch Electron in Nixpkgs, AFAIK - if we even have an Electron package built from source).

Also: There's also another Electron regression to look out for: https://github.com/NixOS/nixpkgs/pull/154003/commits/e06082eda06ee586de17e0a060e8cd0eddd20c69 (hopefully it won't affect Electron 17 as well... :o - this time it's really a regression in Electron but it only seems to affect packages of Linux distribution so it might/should be fixable on our side)
