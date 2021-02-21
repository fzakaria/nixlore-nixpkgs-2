From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidepid: remove module, it's broken
Date: Sun, 21 Feb 2021 11:59:14 +0000
Message-ID: <111635.c782846189@nixpkgs.nixlore.dev>
In-Reply-To: <111635@nixpkgs.nixlore.dev>
References: <111635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111635#issuecomment-782846189
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hidepid` is sufficiently broken, doesn't work with cgroupsv2 (so is a dead end on that front already).

It breaks userspace, like gdm. Having it in the hardened profile is yet another footgun.

Removing it from the module system entirely seems to be the right course of action - if people want to bring it back once these bugs are fixed, there's always the possibility to re-introduce, but we should probably ship less footguns.

@xaverdh, can you update the PR, and add a small release note entry?
