From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and qtwebengine based browsers have broken text rendering (invisible)
Date: Thu, 22 Jul 2021 14:21:40 +0000
Message-ID: <131074.c884952978@nixpkgs.nixlore.dev>
In-Reply-To: <131074@nixpkgs.nixlore.dev>
References: <131074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131074#issuecomment-884952978
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm personally experiencing this in both qutebrowser and Chromium (but Chromium works with `--no-sandbox` on the command line). From what I can tell, this does seem to be caused by the glibc 2.33 update:
* Chromium bug tracker issue
  - https://bugs.chromium.org/p/chromium/issues/detail?id=1164975
* QtWebEngine bug tracker issue
  - https://bugreports.qt.io/browse/QTBUG-92969
* Fix in Chromium
  - ~~https://chromium.googlesource.com/chromium/src/+/7dc8a6aaa03d40a92150d86abd3f2fc4ba807193 (seems to be in versions since 92)~~ (this one got reverted)
  - https://chromium.googlesource.com/chromium/src/+/60d5e803ef2a4874d29799b638754152285e0ed9 (in version 94, the current dev channel version)
* Fedora patches for Chromium and QtWebEngine
  - https://src.fedoraproject.org/rpms/chromium/blob/rawhide/f/chromium-90.0.4430.72-fstatfix.patch
  - https://src.fedoraproject.org/rpms/qt5-qtwebengine/blob/rawhide/f/qtwebengine-everywhere-src-5.15.5-%231904652.patch
* Arch patches for Chromium and QtWebEngine
  - https://github.com/archlinux/svntogit-packages/blob/packages/chromium/trunk/linux-sandbox-fix-fstatat-crash.patch
  - https://github.com/archlinux/svntogit-packages/blob/packages/qt5-webengine/trunk/qt5-webengine-glibc-2.33.patch
