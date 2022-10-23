From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: fix env vars not being passed verbatim in job wrappers
Date: Sun, 23 Oct 2022 16:12:28 +0000
Message-ID: <179899.c1288146150@nixpkgs.nixlore.dev>
In-Reply-To: <179899@nixpkgs.nixlore.dev>
References: <179899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179899#issuecomment-1288146150
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Example: For cheap VPS nodes that only allow access to a $HOME directory, one would install borg in $HOME and set `BORG_REMOTE_PATH = "$HOME/path/to/bin/borg"`.

but the builder does not have access to the correct `$HOME` expansion for the target system, and even if it did borg itself does not expand its variables so it'd either see something completely wrong (as you noted) or not fully expanded. or am i missing something?
