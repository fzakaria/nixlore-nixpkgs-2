From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use lib.boolToCMakeString where possible
Date: Fri, 19 Aug 2022 21:56:40 +0000
Message-ID: <187347.c1221120395@nixpkgs.nixlore.dev>
In-Reply-To: <187347@nixpkgs.nixlore.dev>
References: <187347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187347#issuecomment-1221120395
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake also [supports `true`/`false`](https://cmake.org/cmake/help/latest/command/if.html#basic-expressions) so I wonder if we need a separate built-in. Though this being CMake, I would not be surprised if some people used string comparison on option values. Ideally, we would use the full [`-D${flagName}:BOOL=ON` form](https://cmake.org/cmake/help/latest/manual/cmake.1.html#options) (though as far as I can tell, the type will only be used when viewing the build directory with cmake-gui).
