From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: root coredumps warn "Cannot resolve systemd-coredump user"
Date: Thu, 29 Jul 2021 12:58:50 +0000
Message-ID: <120803.c889121693@nixpkgs.nixlore.dev>
In-Reply-To: <120803@nixpkgs.nixlore.dev>
References: <120803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120803#issuecomment-889121693
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm I see the log messages:

```
Jul 29 14:49:38 tp sudo[695842]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=1000)
Jul 29 14:49:38 tp systemd[1]: Started Process Core Dump (PID 695844/UID 0).
Jul 29 14:49:38 tp systemd-coredump[695845]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Jul 29 14:49:38 tp systemd-coredump[695845]: [🡕] Process 695843 (foo) of user 0 dumped core.
Jul 29 14:49:38 tp sudo[695842]: pam_unix(sudo:session): session closed for user root
```

I looked at `src/coredump/coredump.c`. It seems systemd-coredump wants to drop privileges to a `systemd-coredump` user (but falls back to root if it can't find it).

`sysusers.d/systemd.conf.in` suggests we should create it (like we create one for `systemd-networkd`).

I opened https://github.com/NixOS/nixpkgs/pull/131948, which does that.
