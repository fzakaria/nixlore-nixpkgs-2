From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix shellcheck SC2148 and SC1008
Date: Sat, 04 Dec 2021 01:55:38 +0000
Message-ID: <146601.c985945107@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601#issuecomment-985945107
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set this as a draft, for several reasons:

- Most importantly, a better solution would be to rename the files from .sh to .bash, which would clearly indicate to anyone reading it (including tools like ShellCheck) that the shell dialect matters, and that programmers should feel free to use bashisms to improve maintainability, speed, etc.
- Someone could fairly easily create one PR per package, which would be much easier to get merged individually.
- There seems to be no clear standard for shebang lines in this project. Some scripts seem to use `#!/bin/sh` when they shouldn't, because they contain bashisms. Others use `#!/usr/bin/env bash`, `#!/usr/bin/env nix-shell` plus `#!nix-shell -i bash -p …`, others again use `#!@shell@` or `#!@runtimeShell@`. I don't know whether all of these forms are helpful, and if so, when they should each be used.
