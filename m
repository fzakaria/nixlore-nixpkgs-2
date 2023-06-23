From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: discard string context for X-Restart-Triggers
Date: Fri, 23 Jun 2023 09:56:57 +0000
Message-ID: <236367.c1604034872@nixpkgs.nixlore.dev>
In-Reply-To: <236367@nixpkgs.nixlore.dev>
References: <236367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236367#issuecomment-1604034872
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess if the question was "why do you not want to pull `X-Restart-Triggers` paths into the closure", the answer seemed pretty obvious: save network bandwidth and disk space by reducing closure bloat. Now, if you don't think that's a _good enough_ answer, that's perfectly okay. But it is a legitimate answer.

But you don't save disk space/closure bloat. If let's say the restart trigger is nginx and its config file store path, while the process itself reads through a symlink in /etc/, no matter if you discard the string context or not, nginx needs that config file to start, so you need to have it somewhere in the closure anyways.
