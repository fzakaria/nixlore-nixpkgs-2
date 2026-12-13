From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_qucs-s:_25.2.0_=E2=86=92_26.2.0?=
Date: Sun, 13 Dec 2026 19:56:54 +0000
Message-ID: <598358.c7679298006@nixpkgs.nixlore.dev>
In-Reply-To: <598358@nixpkgs.nixlore.dev>
References: <598358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598358#issuecomment-7679298006
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qucs-s also fails to build on aarch64-darwin at 25.2.0, with or without the sandbox.  `qt3_compat` uses the Qt include directories without linking `Qt6::Widgets`, and libc++ 22 compares `std::set<QPoint>` keys with `std::less<void>`, which skips the `std::less<QPoint>` specialization.  This fixed 25.2.0 for me (not built against 26.2.0):
```nix
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
    echo 'target_link_libraries(qt3_compat Qt6::Widgets)' >> qucs/qt3_compat/CMakeLists.txt
    substituteInPlace qucs/healer.cpp \
      --replace-fail '#include <set>' $'#include <set>\ninline bool operator<(const QPoint& lhs, const QPoint& rhs) { return lhs.x() == rhs.x() ? lhs.y() < rhs.y() : lhs.x() < rhs.x(); }'
  '';
```
