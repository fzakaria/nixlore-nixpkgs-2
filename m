From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement does not work well with UMask=0077 + non-root user
Date: Sat, 08 Oct 2022 10:19:50 +0000
Message-ID: <147599.c1272286471@nixpkgs.nixlore.dev>
In-Reply-To: <147599@nixpkgs.nixlore.dev>
References: <147599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147599#issuecomment-1272286471
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd[60366]: Failed to create directory at /var/empty/usr: Operation not permitted

That error message is unrelated, it's always there iirc but systemd continues anyway.
If your service doesn't run and you don't have more logs you'll need to log further, I generally just go full logs and `strace -f -p 1 -o /tmp/systemd-strace` then restart the service and look at that.
