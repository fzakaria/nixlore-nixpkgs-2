From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea v1.17.3: "159 bad syscall" when running systemd pre-exec script
Date: Thu, 03 Nov 2022 22:07:23 +0000
Message-ID: <199234.c1302729218@nixpkgs.nixlore.dev>
In-Reply-To: <199234@nixpkgs.nixlore.dev>
References: <199234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199234#issuecomment-1302729218
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a stupid error on my part.

The syscall that made the program crash was `160: setrlimit`, which is part of `@resources`, which was reallowed in #197472. I had configured the gitea package to be from nixpkgs unstable, but the `services.gitea` module itself was still from nixpkgs stable. As a consequence, the systemd unit for gitea still had `@resources` blacklisted.

No action needed.
