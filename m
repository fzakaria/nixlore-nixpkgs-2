From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digikam is broken on release-20.09
Date: Tue, 29 Sep 2020 18:39:00 +0000
Message-ID: <98879.c700905352@nixpkgs.nixlore.dev>
In-Reply-To: <98879@nixpkgs.nixlore.dev>
References: <98879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98879#issuecomment-700905352
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pulled release-19.09 (now on cb0c38404c4644422064d022b308dcd84c868334) and the broken dependency is fixed, but now digikam itself breaks:

```
$ nix-build -A digikam
[...]
[ 92%] Building CXX object core/dplugins/dimg/heif/CMakeFiles/DImg_HEIF_Plugin.dir/libde265/fallback-motion.cc.o
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/w5q3ilbzl72z0vq0yf7fdhsymgc961hv-qtwebengine-5.12.7/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::WebContentsAdapter::findText(QString const&, bool, bool)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/w5q3ilbzl72z0vq0yf7fdhsymgc961hv-qtwebengine-5.12.7/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::WebContentsAdapter::isFindTextInProgress() const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/w5q3ilbzl72z0vq0yf7fdhsymgc961hv-qtwebengine-5.12.7/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::ProfileAdapter::clearCustomUrlSchemeHandlers()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/w5q3ilbzl72z0vq0yf7fdhsymgc961hv-qtwebengine-5.12.7/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::WebContentsAdapter::recentlyAudible()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/w5q3ilbzl72z0vq0yf7fdhsymgc961hv-qtwebengine-5.12.7/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::WebContentsAdapter::stopFinding()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/w5q3ilbzl72z0vq0yf7fdhsymgc961hv-qtwebengine-5.12.7/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::ProfileAdapter::addCustomUrlSchemeHandler(QByteArray const&, QWebEngineUrlSchemeHandler*)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/w5q3ilbzl72z0vq0yf7fdhsymgc961hv-qtwebengine-5.12.7/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::ProfileAdapter::removeCustomUrlSchemeHandler(QWebEngineUrlSchemeHandler*)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/w5q3ilbzl72z0vq0yf7fdhsymgc961hv-qtwebengine-5.12.7/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::ProfileAdapter::customUrlSchemeHandlers() const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/w5q3ilbzl72z0vq0yf7fdhsymgc961hv-qtwebengine-5.12.7/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::ProfileAdapter::takeCustomUrlSchemeHandler(QByteArray const&)@Qt_5'
collect2: error: ld returned 1 exit status
make[2]: *** [core/showfoto/CMakeFiles/showfoto.dir/build.make:516: core/showfoto/showfoto] Error 1
make[1]: *** [CMakeFiles/Makefile2:18330: core/showfoto/CMakeFiles/showfoto.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[...]
builder for '/nix/store/4ggy5641gigbphbd9jmqg3scqwx46via-digikam-6.4.0.drv' failed with exit code 2
error: build of '/nix/store/4ggy5641gigbphbd9jmqg3scqwx46via-digikam-6.4.0.drv' on 'ssh://nix-remote-build@buildserver' failed: builder for '/nix/store/4ggy5641gigbphbd9jmqg3scqwx46via-digikam-6.4.0.drv' failed with exit code 2
builder for '/nix/store/4ggy5641gigbphbd9jmqg3scqwx46via-digikam-6.4.0.drv' failed with exit code 1
error: build of '/nix/store/4ggy5641gigbphbd9jmqg3scqwx46via-digikam-6.4.0.drv' failed
```
