From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake find_package cannot find files with multi-output derivations
Date: Wed, 12 Aug 2020 12:34:45 +0000
Message-ID: <95232.c672843964@nixpkgs.nixlore.dev>
In-Reply-To: <95232@nixpkgs.nixlore.dev>
References: <95232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95232#issuecomment-672843964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the issue is caused by passing relative `CMAKE_INSTALL_LIBDIR`:

https://github.com/Kitware/CMake/blob/ce7408514c98d39612c7f1e1d85929c223f71068/Source/cmExportInstallFileGenerator.cxx#L185-L201

we should fix that instead as described in https://github.com/jtojnar/cmake-snips#concatenating-paths-when-building-pkg-config-files.
