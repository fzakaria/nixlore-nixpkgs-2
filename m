From: "mrexodia" <mrexodia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cmake: make check-pc-files hook also check .cmake files
Date: Thu, 08 Aug 2024 22:43:44 +0000
Message-ID: <247474.c2276802851@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474#issuecomment-2276802851
X-GitHub-Login: mrexodia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chayleaf

> Leaving aside whether this should be reconsidered like Fedora did

Do you have any links to discussions they had from that time? The fix proposed by the hook is to use `CMAKE_INSTALL_FULL_LIBDIR`, but this appears to conflict with how Meson is doing it (at least according to this post: https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/). It is also breaking the ability for pkg-config (and `<package>Config.cmake` files) to be relocatable, so it seems like a confusing solution to me...
