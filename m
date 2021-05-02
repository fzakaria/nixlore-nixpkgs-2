From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nftables: Allow use with iptables
Date: Sun, 02 May 2021 18:21:04 +0000
Message-ID: <121517.r649940578@nixpkgs.nixlore.dev>
In-Reply-To: <121517@nixpkgs.nixlore.dev>
References: <121517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121517#pullrequestreview-649940578
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not really happy with removing the warning.

Given the current state of nftables in NixOS we shouldn't allow enabling both nftables and iptables at the same time by accident. I could imagine that there are a few users who might assume that `nftables` (once enabled) is used for all the builtin firewalling and that `iptables` is no longer used.

Perhaps we need to be a bit more picky about the users intend. How about introducing an enum of sorts that lets you select if you want `iptables`, `nftables` or both?

In any way this requires a changelog entry to inform users about the change.

Another thing to keep in mind with this change: We have modules that operate under the assumption that only one of them is enabled but not both of them. Some of these seem to be the `sshguard` and the `fail2ban` modules.
