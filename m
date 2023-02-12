From: "rusty-snake" <rusty-snake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.70 -> 0.9.72
Date: Sun, 12 Feb 2023 13:40:31 +0000
Message-ID: <211245.c1427036466@nixpkgs.nixlore.dev>
In-Reply-To: <211245@nixpkgs.nixlore.dev>
References: <211245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211245#issuecomment-1427036466
X-GitHub-Login: rusty-snake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny The cause for this is very likely the fact that specifying the the end-of-option indicator `--` causes firejail to start the program via `$SHELL -c <PROGRAM>` rather than using `execve(<PROGRAM>)` as it does w/o end-of-option indicator.

See also:

- https://github.com/netblue30/firejail/issues/5599
- https://github.com/netblue30/firejail/issues/5605
- https://github.com/netblue30/firejail/issues/5606
