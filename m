From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool,libtool_1_5: don't fix libtool
Date: Sun, 03 Jul 2022 18:21:25 +0000
Message-ID: <180018.r1026883280@nixpkgs.nixlore.dev>
In-Reply-To: <180018@nixpkgs.nixlore.dev>
References: <180018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180018#pullrequestreview-1026883280
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> as well as by testing the build of the bootstrap files and Nix for mips64el to make sure that didn't regress from 97c4382 ("fixLibtool(): patch ./configure, add file to common-path.nix").

Thanks for checking this.

97c4382 is only needed for dealing with packages that vendor pieces of libtool older than 1.4.7 (which is still a lot of software).  So it is definitely safe to disable it for libtool 1.5.

I'm re-running the mips64el bootstrap with this commit.  It will take a day or two to finish but I don't expect any problems.

Reviewed-by: ghost <ghost@users.noreply.github.com>
