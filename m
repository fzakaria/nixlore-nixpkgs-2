From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.PkgConfig fails to cross-compile
Date: Fri, 03 Sep 2021 09:16:26 +0000
Message-ID: <115170.c912390273@nixpkgs.nixlore.dev>
In-Reply-To: <115170@nixpkgs.nixlore.dev>
References: <115170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115170#issuecomment-912390273
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick look: Seems like PkgConfig depends on File::Glob::bsd_glob during build (which uses miniperl).  Maybe adding a [stub](https://github.com/arsv/perl-cross/tree/master/cnf/stub) for `File::Glob::bsd_glob` wrapping `glob` to in perl-cross is the way to go?

PS: I'm not sure if this is the correct approach, not very familiar with cross compilation. Any ideas on how to fix? @zakame @alyssais
