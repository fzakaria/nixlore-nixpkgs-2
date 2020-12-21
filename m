From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next with systemd privacy fix
Date: Mon, 21 Dec 2020 08:42:53 +0000
Message-ID: <107086.c748849140@nixpkgs.nixlore.dev>
In-Reply-To: <107086@nixpkgs.nixlore.dev>
References: <107086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107086#issuecomment-748849140
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error seems to be:
```
ld: unknown option: -dynamic-linker=/usr/lib/dyld
```
(from https://hydra.nixos.org/build/133170060/nixlog/12/tail)

Which looks like it was added by https://github.com/NixOS/nixpkgs/pull/106908. Previously `-dynamic-linker` was only passed when `! stdenv.isDarwin`, but it was made unconditional. Looking at the [man page for ld](https://www.unix.com/man-page/osx/1/ld/) and the [source of ld64](https://github.com/tpoechtrager/cctools-port/blob/ae9675d50dae4e77d2b09f6d27daa356419de2de/cctools/ld64/src/ld/Options.cpp#L4501-L4503) we use, it looks like it can only be set by an environment variable and there's no equivalent command line flag. The wrappers should probably only pass this flag when the linker is known to be support it.
