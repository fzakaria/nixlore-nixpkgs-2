From: "zk395" <zk395@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_vice_3.6.1_=E2=86=92_vice_3.7.1?=
Date: Sat, 25 Mar 2023 03:50:49 +0000
Message-ID: <222997.c1483709587@nixpkgs.nixlore.dev>
In-Reply-To: <222997@nixpkgs.nixlore.dev>
References: <222997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222997#issuecomment-1483709587
X-GitHub-Login: zk395
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional details: For some reason I was getting a segfault attempting to run the x128 (Commodore 128 emulator) binary from the current (3.6.1) package. Not sure if it is related to deprecated configure flags (see below). 

Taking a look at the configure file at:

https://sourceforge.net/p/vice-emu/code/HEAD/tree/tags/v3.7.1/vice/configure.ac 

It seems that some of the configureFlags used in the current expression in nixpkgs are deprecated. Notably, --enable-gnomeui has been replaced with --enable-gtk3ui, which is obviously using GTK3 instead of GTK2. The program can additionally be built with SDL1 or SDL2 but it seems that the developers recommend the GTK3 build, so perhaps it would be best to stick with that? At any rate, the package inputs need a look-over as well.
