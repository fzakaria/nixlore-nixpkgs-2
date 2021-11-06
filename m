From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686-linux bash segfaults in QEMU VM on x86_64 host
Date: Sat, 06 Nov 2021 08:50:38 +0000
Message-ID: <133608.c962420412@nixpkgs.nixlore.dev>
In-Reply-To: <133608@nixpkgs.nixlore.dev>
References: <133608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133608#issuecomment-962420412
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had an issue that we believe to be similar, other notes:

- On `qemu-system-i386` Linux does complain on AMD cpus that the cpu is not smp safe, we did not ascertain, whether this false positive is correlated to any issue, only that it does not happen in intel cpus.
- We tried `-cpu host` to see, if it would affect any of our issues, this only caused other issues (git log says frequent stalls/timeouts). This was also the case with `mitigations=off`. Also this was after moving to `qemu-system-x86_64`, so not probably related.
- using `qemu-system-x86_64` with 32-bit kernel and userland made the issue go away.
