From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Sun, 14 Jan 2024 22:13:48 +0000
Message-ID: <258680.c1891088554@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#issuecomment-1891088554
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jzbor indeed, @lf- has it right.

> In contrast, network.target is a passive unit (i.e. pulled in by the provider of the functionality

The "provider" is e.g. `systemd-networkd.service`, so that is the service that should be pulling `network.target` in. `systemd-networkd.service` gets pulled in by the administrator by enabling it, which makes it wanted by `multi-user.target`.
