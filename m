From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Fri, 15 Oct 2021 05:27:39 +0000
Message-ID: <139887.c944013953@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#issuecomment-944013953
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > launching rstudio when version is at `2021.09.0+351`
> > ```
> > 2021-10-12T20:24:11.343878Z [rdesktop] ERROR system error 2 (No such file or directory) [path: /nix/store/nyv8aap6qwbbjyszxbly5mlvzyqlvyik-RStudio-2021.09.0+351/lib/rstudio/bin/resources/html/loading.html]; OCCURRED AT rstudio::core::Error rstudio::core::FilePath::openForRead(std::shared_ptr<std::basic_istream<char> >&) const src/cpp/shared_core/FilePath.cpp:1453; LOGGED FROM: void rstudio::desktop::MainWindow::onLoadFinished(bool) src/cpp/desktop/DesktopMainWindow.cpp:714
> > ```
>
> Did you report this upstream?

grepping the repo i found
```
src/cpp/desktop/DesktopOptions.cpp
459:FilePath Options::resourcesPath() const
460-{
461:   if (resourcesPath_.isEmpty())
462-   {
463-#ifdef RSTUDIO_PACKAGE_BUILD
464-      // release configuration: the 'resources' folder is
465-      // part of the supporting files folder
466:      resourcesPath_ = supportingFilePath().completePath("resources");
467-#else
468-      // developer configuration: the 'resources' folder is
469-      // a sibling of the RStudio executable
470:      resourcesPath_ = scriptsPath().completePath("resources");
471-#endif
472-   }
473-
474:   return resourcesPath_
```
so i'll try `-DRSTUDIO_PACKAGE_BUILD=1`
which is set in https://github.com/rstudio/rstudio/blob/5defcf967a3f1ba06ad9d4b289fff33efacb62a6/package/linux/make-package#L78 during their builds
