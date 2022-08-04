From: "AnatolyPopov" <AnatolyPopov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_jetbrains.jdk:_openjdk11_(11.0.13-b1751.25)_?= =?utf-8?q?=E2=86=92_openjdk17_(17.0.3-b469.37)?=
Date: Thu, 04 Aug 2022 07:28:30 +0000
Message-ID: <183763.c1204873021@nixpkgs.nixlore.dev>
In-Reply-To: <183763@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763#issuecomment-1204873021
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabianhjr I did take a look into these things and for some reason I still managed to build JBR17 locally. 
It depends on openjdk17 that I believe is bootstrapped via openjdk17-bootstrap that is defined as https://github.com/NixOS/nixpkgs/blob/511e56d76cf528afcbff2e5c7930a791e5484eee/pkgs/top-level/java-packages.nix#L126

So when I'm trying to build JBR17 I'm getting an error with wrong bootstrap version complaining about openjdk16 and asking for JDK 11.

I also looked into the sources of JBR 17 and there required bootstrap versions are 17,18,19 AFAIR. 
So I believe something goes wrong somewhere and seems the build for JBR17 needs to be changed.

Or can I you say what am I doing wrong?
