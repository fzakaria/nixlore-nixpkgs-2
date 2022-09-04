From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] last: 1406 -> 1409
Date: Sun, 04 Sep 2022 00:33:00 +0000
Message-ID: <188785.c1236222870@nixpkgs.nixlore.dev>
In-Reply-To: <188785@nixpkgs.nixlore.dev>
References: <188785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188785#issuecomment-1236222870
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow they did. I had the old source in my store still, they updated a makefile variable:

```
--- ./old/
+++ ./result/
│   --- ./old/src
├── +++ ./result/src
│ │   --- ./old/src/makefile
│ ├── +++ ./result/src/makefile
│ │ @@ -140,15 +140,15 @@
│ │  GeneticCodeData.hh: ../data/gc.prt
│ │     ../build/gc-inc.sh ../data/gc.prt > $@
│ │  
│ │  ScoreMatrixData.hh: ../data/*.mat
│ │     ../build/mat-inc.sh ../data/*.mat > $@
│ │  
│ │  VERSION1 = git describe --dirty
│ │ -VERSION2 = echo ' (HEAD -> main, tag: 1409) ' | sed -e 's/.*tag: *//' -e 's/[,) ].*//'
│ │ +VERSION2 = echo ' (tag: 1409) ' | sed -e 's/.*tag: *//' -e 's/[,) ].*//'
│ │  
│ │  VERSION = \"`test -e ../.git && $(VERSION1) || $(VERSION2)`\"
│ │  
│ │  version.hh: FORCE
│ │     echo $(VERSION) | cmp -s $@ - || echo $(VERSION) > $@
│ │  
│ │  FORCE:

```
