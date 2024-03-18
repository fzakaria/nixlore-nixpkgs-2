From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Mon, 18 Mar 2024 10:21:14 +0000
Message-ID: <248456.c2003485328@nixpkgs.nixlore.dev>
In-Reply-To: <248456@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#issuecomment-2003485328
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Most internal helper process executables were moved to $PREFIX/libexec. The way that Ladybird/CMakeLists.txt reads CMAKE_INSTALL_LIBEXECDIR to embed in the binary really really wants the path to be relative to $CMAKE_INSTALL_PREFIX rather than an absolute path. I'm assuming that nixpkgs would rather we patch the CMakeLists.txt than pass a relative path with -DCMAKE_INSTALL_LIBEXECDIR=libexec?

If you add something like this to make the absolute path relative into the upstream CMakeLists.txt, then it should just work for both cases: https://git.dblsaiko.net/nucom/tree/CMakeLists.txt#n32
