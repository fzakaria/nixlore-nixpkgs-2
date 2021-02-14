From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Sun, 14 Feb 2021 13:48:59 +0000
Message-ID: <112145.c778780622@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-778780622
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wiping `/var/lib/acme` and then rebooting fixes the problem. This suggests that the new module is correct when starting from empty state, but that the previous module could end up in situations which are incompatible with the new module.

`systemd-tmpfiles --cat-config | grep .well-known` has no output on my system.
