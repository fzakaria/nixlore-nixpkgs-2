From: "ntamas" <ntamas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Fri, 26 Mar 2021 08:32:59 +0000
Message-ID: <117512.c808037085@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-808037085
X-GitHub-Login: ntamas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @szhorvat `igraph.pc` is generated at build time from `igraph.pc.in`, which fills the paths from the `${CMAKE_INSTALL_PREFIX}` variable. If the installation is performed into a temporary directory, then this temporary directory will appear in `igraph.pc` because as far as CMake is concerned, _this_ is where `igraph` is being installed.

On the other hand, I totally understand that this is unsuitable for package maintainers because the typical way of building a package on pretty much any Linux-based system is to install the library into a staging area and then bundle the staging area into a package file. If anyone knows about any other CMake-based packages that handle this better than igraph, I'd be interested to learn about best practices.
