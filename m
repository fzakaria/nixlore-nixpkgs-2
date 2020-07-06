From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzip: 1.6.1 -> 1.7.1
Date: Mon, 06 Jul 2020 06:07:30 +0000
Message-ID: <90610.c654034293@nixpkgs.nixlore.dev>
In-Reply-To: <90610@nixpkgs.nixlore.dev>
References: <90610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90610#issuecomment-654034293
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
* https://libzip.org/news/release-1.7.0.html
* https://libzip.org/news/release-1.7.1.html

Looks like it will be necessary to fix the newly available CMake module. The project does not even make the `includedir` configurable:

https://github.com/nih-at/libzip/blob/4fba16a97928f7ec2a77745ae44ca206ff8336a1/lib/CMakeLists.txt#L181

So we will need to add `GNUInstallDirs` support (include the module and replace `$<INSTALL_INTERFACE:include>` by `$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>` at minimum)

The pkg-config file should also be fixed as described in https://github.com/jtojnar/cmake-snips#concatenating-paths-when-building-pkg-config-files so that we do not need to replace it:

https://github.com/nih-at/libzip/blob/1d543702ce1a55119dd179bef39cc257ebbcd9f2/CMakeLists.txt#L311-L313
