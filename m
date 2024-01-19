From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Fri, 19 Jan 2024 01:37:19 +0000
Message-ID: <258680.c1899495995@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#issuecomment-1899495995
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Had a last look and noticed you were starting `network-online.target` manually on tests that wait for it. Is that in lieu of a proper network configuration, or why did that become necessary?

That's because the test scripts depend on the network getting started, and "wait for unit" does not mean `Wants=`, but only `After=`, as I understand it, so they would get stuck. Starting it explicitly is a command line way of saying "my script is Wants=network-online.target After=network-online.target".
