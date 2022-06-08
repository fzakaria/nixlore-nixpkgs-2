From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio doesn't build anymore
Date: Wed, 08 Jun 2022 12:55:18 +0000
Message-ID: <172313.c1149878699@nixpkgs.nixlore.dev>
In-Reply-To: <172313@nixpkgs.nixlore.dev>
References: <172313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172313#issuecomment-1149878699
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have investigated the same problem during the change the branch from 21.11 to 22.05.

I assume the error is related to the new compiler version (gcc 11 and later) will not compile the rstudio version. I've tried myself to fix this error, but the R version that is linked to rstudio is also too new, this will have some errors during changed headers of the new R version.

The only solution would be to raise to the current rstudio version. I have prepared the update [here](https://github.com/MrTarantoga/nixpkgs/commit/89b3ff9301efd83014a631d35c064c00a77e56cb). But currently I am not able to start rstudio correctly:

> TTY detected. Printing informational message about logging configuration. Logging configuration loaded from '/etc/xdg:/home/goetz/.nix-profile/etc/xdg:/etc/profiles/per-user/goetz/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg:/nix/store/15fs19rshpzj57hw130n76w0fqhmxpsm-gnome-settings-daemon-42.2/etc/xdg/rstudio/logging.conf'. Logging to '/home/goetz/.local/share/rstudio/log/rdesktop.log'.
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
2022-06-08T12:12:40.894937Z [rdesktop] ERROR system error 2 (No such file or directory) [path: /nix/store/s1jjw29757y4ilsrkb0n1ylayfl9m52x-RStudio-2022.02.3+492/lib/rstudio/bin/resources/stylesheets/rstudio-gnome-light.qss]; OCCURRED AT rstudio::core::Error rstudio::core::FilePath::openForRead(std::shared_ptr<std::basic_istream<char> >&) const src/cpp/shared_core/FilePath.cpp:1461; LOGGED FROM: void rstudio::desktop::applyDesktopTheme(QWidget*, bool) src/cpp/desktop/DesktopUtils.cpp:176
2022-06-08T12:12:41.358884Z [rdesktop] ERROR system error 2 (No such file or directory) [path: /nix/store/s1jjw29757y4ilsrkb0n1ylayfl9m52x-RStudio-2022.02.3+492/lib/rstudio/bin/resources/html/error.html]; OCCURRED AT rstudio::core::Error rstudio::core::FilePath::openForRead(std::shared_ptr<std::basic_istream<char> >&) const src/cpp/shared_core/FilePath.cpp:1461; LOGGED FROM: void rstudio::desktop::SessionLauncher::showLaunchErrorPage() src/cpp/desktop/DesktopSessionLauncher.cpp:379
2022-06-08T12:12:41.359539Z [rdesktop] ERROR system error 2 (No such file or directory) [path: /nix/store/s1jjw29757y4ilsrkb0n1ylayfl9m52x-RStudio-2022.02.3+492/lib/rstudio/bin/resources/html/loading.html]; OCCURRED AT rstudio::core::Error rstudio::core::FilePath::openForRead(std::shared_ptr<std::basic_istream<char> >&) const src/cpp/shared_core/FilePath.cpp:1461; LOGGED FROM: void rstudio::desktop::MainWindow::onLoadFinished(bool) src/cpp/desktop/DesktopMainWindow.cpp:714
"Uncaught TypeError: Cannot read property 'notifyRCrashed' of undefined"
2022-06-08T12:12:41.364791Z [rdesktop] ERROR system error 2 (No such file or directory) [path: /nix/store/s1jjw29757y4ilsrkb0n1ylayfl9m52x-RStudio-2022.02.3+492/lib/rstudio/bin/resources/html/loading.html]; OCCURRED AT rstudio::core::Error rstudio::core::FilePath::openForRead(std::shared_ptr<std::basic_istream<char> >&) const src/cpp/shared_core/FilePath.cpp:1461; LOGGED FROM: void rstudio::desktop::MainWindow::onLoadFinished(bool) src/cpp/desktop/DesktopMainWindow.cpp:714
2022-06-08T12:12:41.574135Z [rdesktop] ERROR system error 2 (No such file or directory) [path: /nix/store/s1jjw29757y4ilsrkb0n1ylayfl9m52x-RStudio-2022.02.3+492/lib/rstudio/bin/resources/html/loading.html]; OCCURRED AT rstudio::core::Error rstudio::core::FilePath::openForRead(std::shared_ptr<std::basic_istream<char> >&) const src/cpp/shared_core/FilePath.cpp:1461; LOGGED FROM: void rstudio::desktop::MainWindow::onLoadFinished(bool) src/cpp/desktop/DesktopMainWindow.cpp:714

Maybe the maintainer can help me?
