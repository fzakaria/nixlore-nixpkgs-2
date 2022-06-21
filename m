From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: unbreak on darwin using VTK_VERSIONED_INSTALL
Date: Tue, 21 Jun 2022 16:17:51 +0000
Message-ID: <178291.c1161972436@nixpkgs.nixlore.dev>
In-Reply-To: <178291@nixpkgs.nixlore.dev>
References: <178291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178291#issuecomment-1161972436
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it not use `${VTK_LIBRARY_DIRS}`? If not, then it's a bug there. https://cmake.org/cmake/help/v3.0/module/FindVTK.html

It doesn't, since it's using QVTK which is apparently different for some unholy reason. Also, that link is [outdated](https://cmake.org/cmake/help/latest/module/FindVTK.html) and it is using the now-recommended `FIND_PACKAGE(VTK)` but that is the non-Qt VTK and `FIND_PACKAGE(QVTK)` does not do the fancy stuff `VTKConfig.cmake` does[^1].

[^1]: Well, it sort of does, `vtkWithQt5`'s `lib/cmake` also has a `VTKConfig` but `vtk` seems to be prioritized for whatever reason.[^2]
[^2]: I have no idea how `vtk` even got into this pile since it's not a direct dependency of `rtabmap`, only `vtkWithQt5` is.

Could we maybe settle on adding a `$out/include/vtk` symlink to `vtk-x.x`? That way patching `rtabmap` will be trivial.
