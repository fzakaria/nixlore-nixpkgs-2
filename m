From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Mon, 09 Oct 2023 13:55:25 +0000
Message-ID: <259039.c1753063458@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1753063458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any curious in the size difference which is IMO whatever:

```
security-wrapper: ε → ∅, -265.9 KiB
security-wrapper-arp: ε → ∅, -16.6 KiB
security-wrapper-arp-scan-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-chsh-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-dbus-daemon-launch: ε → ∅, -16.6 KiB
security-wrapper-dbus-daemon-launch-helper-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-fusermount-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-fusermount3: ε → ∅, -16.6 KiB
security-wrapper-fusermount3-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-iotop-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-mount-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-mtr: ε → ∅, -16.6 KiB
security-wrapper-mtr-packet-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-newgidmap-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-newgrp-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-newuidmap-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-passwd-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-ping-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-plocate-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-sg-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-su-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-sudo-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-sudoedit-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-tcpdump-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-umount-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
security-wrapper-unix_chkpwd: ε → ∅, -16.6 KiB
security-wrapper-unix_chkpwd-x86_64-unknown-linux: ∅ → ε, +62.9 KiB
```

but the names of the wrappers are now rather long and ugly because we are doing cross compile but that's only cosmetic.
