From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: handle passwords with spaces
Date: Sun, 06 Nov 2022 12:34:18 +0000
Message-ID: <192890.r1169589685@nixpkgs.nixlore.dev>
In-Reply-To: <192890@nixpkgs.nixlore.dev>
References: <192890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192890#pullrequestreview-1169589685
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is quite ugly, I'd suggest removing `--database-pass` and `--admin-pass` from `installFlags` and inlining them on the command line (so that there's no need for the DBPASS and ADMINPASS variables either), and using [`lib.cli.toGNUCommandLineShell`](https://github.com/NixOS/nixpkgs/blob/master/lib/cli.nix) for the rest of the flags.

It's fine to do this in another PR if this fixes an immediate issue though.

Reviewed-by: ncfavier <ncfavier@users.noreply.github.com>
