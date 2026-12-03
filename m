From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Thu, 03 Dec 2026 01:04:32 +0000
Message-ID: <97152.c7363920786@nixpkgs.nixlore.dev>
In-Reply-To: <97152@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#issuecomment-7363920786
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Rebased onto master and run in a VM on x86_64-linux:
- With default settings the service crash-loops with `sniffer loop failed: Error starting sniffer: any: could not open eventfd: Operation not permitted` (also as root); with `settings.seccomp.enabled = false` it starts and captures, so libbeat's seccomp policy blocks the eventfd that libpcap needs.
- Setting another output without `lib.mkForce` merges with the default `output.elasticsearch.hosts`, and packetbeat exits with `more than one namespace configured accessing 'output'`.
- `literalExample` has been removed from lib, so evaluating the option docs fails with `undefined variable 'literalExample'`.
