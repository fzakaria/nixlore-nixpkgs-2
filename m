From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Sun, 06 Feb 2022 13:49:09 +0000
Message-ID: <158025.c1030836173@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1030836173
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamesluke good catch, that should indeed be a problem. However, when using `strace` that part should unfortunately always fail. I forgot about the details but IIRC the tl;dr is that `strace` is based on the `ptrace` syscall which allows for much more than just tracing (e.g., reading from and writing to memory of the traced program). Therefore one isn't allowed to trace privileged programs as that would allow for easy privilege escalation. Anyway, I gave this a quick test on my system and when I launch Swaylock via strace it also doesn't work and doesn't use `/run/wrappers/bin/unix_chkpwd` (which comes first in `$PATH`). But without `strace` it works as expected.
