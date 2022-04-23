From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sat, 23 Apr 2022 13:31:05 +0000
Message-ID: <155851.c1107472538@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1107472538
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> packagesDB = fetchurl { url = "https://quicklisp.org/packages.sqlite"; hash = "..."; };

Where is this sqlite file in the end supposed to be coming from? I think it is important that the history should be tracked, so that we can go back to any commit and have a working version of the code at that time. If that file (on a remote server?) is not immutable ( and versioned ), then going back in time would not be possible.

> Well, not even distribute, commit…

Yes this would be great. But keep in mind , that sqlite files are binary and diffing them is not easily done via git. There is something like this: https://gist.github.com/peteristhegreat/a028bc3b588baaea09ff67f405af2909 which converts ( and stores !) the sqlite db as a text format, that of SQL statements, into the git tree instead of the binary. This makes diffs looks nice , but has the disadvantage, that user need to setup up such a converter on their git installation in order to be able to work with it. On checkout git would then take the textual form stored in the repo and write it to a local database.
