From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Sun, 16 Jul 2023 16:54:29 +0000
Message-ID: <243298.c1637137657@nixpkgs.nixlore.dev>
In-Reply-To: <243298@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1637137657
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks again for the help @reckenrode . Regarding the `CMAKE_OSX_ARCHITECTURES x86_64` thing: So you tested this build on an m1 aarch64 darwin machine?

I tested on an M1 Max MBP.

> I wonder whether we can / should contribute this fix, and my patch upstream.

I assume such a patch would need to make copying the QML files conditional (e.g., on `MUE_USE_SYSTEM_QML`) because upstream probably wants to continue to embed them along with the Qt frameworks.

> Also, regarding the `postInstall`, Do you get eventually also a `$out/bin/mscore` binary? Is `$out/Applications/mscore.App` needed in addition to `$out/bin/mscore`?

There’s no `$out/bin/mscore`. It only creates the app bundle. If you also want `$out/bin/mscore`, you’ll need to symlink `$out/applications/mscore.app/Contents/MacOS/mscore` to `$out/bin/mscore`.

I also wanted to note there are the following things in `$out`. These don’t look related or required by musescore. If not, can they removed from `$out`?

```
result/include:
gmock/  gtest/  kddockwidgets/  opus/

result/lib:
cmake/  libgmock.a  libgmock_main.a  libgtest.a  libgtest_main.a  libkddockwidgets.a  libopus.a  pkgconfig/
```
