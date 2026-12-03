From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xandikos: use systemd socket activation
Date: Thu, 03 Dec 2026 04:25:06 +0000
Message-ID: <253634.c7367620179@nixpkgs.nixlore.dev>
In-Reply-To: <253634@nixpkgs.nixlore.dev>
References: <253634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253634#issuecomment-7367620179
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Doesn't evaluate at the current head: `python3Packages.systemd` was removed ("use systemd-python instead"); with `systemd-python`, `nixosTests.xandikos` passes on the head and rebased onto master.
- An existing `services.xandikos.address = "0.0.0.0";` (the old IP-only form) still evaluates, but systemd rejects it (`Failed to parse address value in '0.0.0.0'`, socket `bad-setting`), so xandikos never starts and nothing flags it at eval; an assertion that each entry has a port or is a path would make it an eval error.
