From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: include modprobe confg in initrd
Date: Sat, 01 Oct 2022 20:39:56 +0000
Message-ID: <191491.c1264475027@nixpkgs.nixlore.dev>
In-Reply-To: <191491@nixpkgs.nixlore.dev>
References: <191491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191491#issuecomment-1264475027
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About the check: if i understand it right the modprobe file we are loading here is created in any case, [if we are not running a container](https://github.com/NixOS/nixpkgs/blob/c9389643ae662834fd584ffa1898dc52956e1fba/nixos/modules/system/boot/modprobe.nix#L42), and that should not need a initrd, or am i wrong?
> So is the null link more a theoretical thing, or how you archived it that its not present?

Technically, users could override it to be empty I think? And I don't want to couple the initrd module and the modprobe module. The conditions in two files might change over time.
