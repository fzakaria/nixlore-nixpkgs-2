From: "rusty-snake" <rusty-snake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail generating invalid script when Fish is in use
Date: Sat, 19 Feb 2022 12:12:13 +0000
Message-ID: <160389.c1046004249@nixpkgs.nixlore.dev>
In-Reply-To: <160389@nixpkgs.nixlore.dev>
References: <160389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160389#issuecomment-1046004249
X-GitHub-Login: rusty-snake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why is fish interpreting the file

The file is interpreted by bash, but firejail will `execve([$SHELL, "-c", *argv])` like start the program by default unless `shell none` is set (via command-line or profile; or `shell /bin/bash` is used to set `$SHELL`). If `$SHELL` is fish (or any other non-POSIX shell) this breaks.
