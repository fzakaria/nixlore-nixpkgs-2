From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Wed, 16 Sep 2020 15:31:20 +0000
Message-ID: <92708.c693484481@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-693484481
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle so freeimage requires private headers from libtiff (tiffiop.h) and private headers that should be public from libjpeg-turbo (transupp.h). Fedora just disables the plugin, but I assume that that's due to their build system not being powerful enough and the fact that it's not a monorepo, so coordinating changes across is probably hard. Do you think it's acceptable to make these 2 derivations export these headers? It is a simple change that just adds a line to CMakeLists.txt as so (for libjpeg-turbo):
```nix
{
  # ...
  prePatch = ''
    echo 'install(FILES ''${CMAKE_CURRENT_SOURCE_DIR}/transupp.h DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR})' >> CMakeLists.txt
  '';
  # ...
}
```
