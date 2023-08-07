From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] TDE, again!
Date: Mon, 07 Aug 2023 14:13:17 +0000
Message-ID: <239953.c1667938650@nixpkgs.nixlore.dev>
In-Reply-To: <239953@nixpkgs.nixlore.dev>
References: <239953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239953#issuecomment-1667938650
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logging the progress.

# Then

As I said before, I'm restarting and restudying my previous work.

# 2023-08-07

Some compilation errors were catched.
I silenced them by setting `hardeningDisable`.
I should report this to upstream.

# 2023-08-18

I didn't hit the goal of one package per week. It forces me to try 3 today.

I need to generate all hashes upfront, creating an update script for this.

# 2023-08-29

The upstream project provides flat SHA512 hashes for each tarball. It obviates the need of TOFUing them, and makes it easier to script this job. With that in mind, I  have created a confusing Python script in the most quick and dirty way: speedrunning tutorials on `re` and `bs4.BeautifulSoup`.

The only other problem is how to convert these hashes into SRI format...

# 2023-08-31

The updater script is working as expected, at least for tde.tqt3.

# 2023-09-03

TDE provides some scripts that compile, build and install it to many Linux distros *and* FreeBSD.
Grabbing some links to sneak on them later:

https://mirror.git.trinitydesktop.org/gitea/TDE
https://mirror.git.trinitydesktop.org/gitea/TDE/tde-packaging

# 2023-09-05

tde-cmake is a hard dependency of (at least) arts. However it tries to install things at CMAKE_ROOT, which is not encouraged by Nixpkgs.

I tried to seek the nixpkgs codes, but very few of them worry about CMAKE_ROOT, and those who do are a bit obscure to me.
Maybe it will require upstream coordination.

# 2023-10-07

I will simply ignore its cmakelists installation script and use a setup-hook, as every normal Nixpkgs hacker.

# 2023-10-07

tde-cmake should be installed way earlier,  as second package.
Also I am falling on the broken paths problem on pkgconfig files.

https://github.com/NixOS/nixpkgs/issues/144170
