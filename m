From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Thu, 08 Sep 2022 09:52:58 +0000
Message-ID: <177952.c1240489330@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1240489330
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround to avoid radical changes to the compiler toolchains:

create a link (hardlink or symlink) to the workdir of `nix develop`.
that link has no whitespace, so we can use it for `$out`

example:
`/home/user/.cache/nix-develop/xxx` &rarr; `/tmp/yes space`

now we have a simple rpath like
`NIX_LDFLAGS=-rpath /home/user/.cache/nix-develop/xxx/outputs/out/lib`

hardlinks
pro: allow to move workdir within the same filesystem
con: must be on the same filesystem
