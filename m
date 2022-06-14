From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Tue, 14 Jun 2022 20:44:47 +0000
Message-ID: <168413.c1155694702@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1155694702
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 97c43828fb7e016b4ee8fe434bc4d5e0b8a8b4be `fixLibtool(): patch ./configure, add `file` to common-path.nix` broke `abuild` in `staging` and `staging-next`:

```
$ nix build -f. abuild -L
abuild> unpacking sources
abuild> unpacking source archive /nix/store/yipn1z720ag27brbnxak7nhv56qkhrl5-source
abuild> source root is source
abuild> find: unrecognized: -printf
abuild> BusyBox v1.35.0 () multi-call binary.
abuild> Usage: find [-HL] [PATH]... [OPTIONS] [ACTIONS]
abuild> Search for files and perform actions on them.
abuild> First failed action stops processing of current file.
abuild> Defaults: PATH is current directory, action is '-print'
abuild>         -L,-follow      Follow symlinks
abuild>         -H              ...on command line only
abuild>         -xdev           Don't descend directories on other filesystems
abuild>         -maxdepth N     Descend at most N levels. -maxdepth 0 applies
abuild>                         actions to command line arguments only
abuild>         -mindepth N     Don't act on first N levels
abuild>         -depth          Act on directory *after* traversing it
...
```
