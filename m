From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook wraps dylibs in macOS app bundles
Date: Sun, 14 Aug 2022 16:16:38 +0000
Message-ID: <186653.c1214408945@nixpkgs.nixlore.dev>
In-Reply-To: <186653@nixpkgs.nixlore.dev>
References: <186653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186653#issuecomment-1214408945
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know alot of packages that
- use `qmake`
- are marked as supported on Darwin
- produce an app bundle
- put dylibs into the app bundle

And I don't have a Darwin machine at hand rn to do alot of testing, so this is quite the question…

I fetched some random libraries from the x86_64 linux & darwin caches that use various build systems to check for the exec bit and all of them were marked executable. The one package I found that got close enough to your question - `libsForQt5.libqglviewer` uses `qmake` to produce a framework with a dylib in `lib/QGLViewer.framework/Versions/2/QGLViewer` - also marks the library as executable. From that, I would assume that that is the case.
