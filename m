From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam / gtk+3 broken on master
Date: Tue, 06 Apr 2021 16:07:12 +0000
Message-ID: <118155.c814242882@nixpkgs.nixlore.dev>
In-Reply-To: <118155@nixpkgs.nixlore.dev>
References: <118155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118155#issuecomment-814242882
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to 9d03ff52229f36ff4b4e9d0ee2db4a46b90512bb
```
9d03ff52229f36ff4b4e9d0ee2db4a46b90512bb is the first bad commit
commit 9d03ff52229f36ff4b4e9d0ee2db4a46b90512bb
Author: Frederik Rietdijk <fridh@fridh.nl>
Date:   Wed Dec 30 14:49:10 2020 +0100

    python: reproducible builds
    
    Achieve reproducible builds of the interpreter. Note this meant
    disabling optimizations again.

 doc/languages-frameworks/python.section.md         | 17 ++++++++++
 nixos/doc/manual/release-notes/rl-2105.xml         |  6 ++++
 .../interpreters/python/cpython/2.7/default.nix    | 36 ++++++++++++++++------
 .../interpreters/python/cpython/default.nix        | 33 ++++++++++++--------
 4 files changed, 71 insertions(+), 21 deletions(-)
bisect run success
```
And indeed it fails differently (later during testing) after reverting that
```
25/31 tracker:data+slow / sparql                      FAIL             1.15s   killed by signal 5 SIGTRAP
```
