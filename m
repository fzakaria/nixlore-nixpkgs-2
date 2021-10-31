From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Qt 5.15.3
Date: Sun, 31 Oct 2021 12:13:25 +0000
Message-ID: <143852.c955688577@nixpkgs.nixlore.dev>
In-Reply-To: <143852@nixpkgs.nixlore.dev>
References: <143852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143852#issuecomment-955688577
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sddm` build is failing:

```
/build/source/src/daemon/XorgDisplayServer.cpp: In constructor 'SDDM::XorgDisplayServer::XorgDisplayServer(SDDM::Display*)':
/build/source/src/daemon/XorgDisplayServer.cpp:68:42: error: use of deleted function 'QCharRef& QCharRef::operator=(char)'
   68 |             m_cookie[i] = digits[dis(gen)];
      |                                          ^
In file included from /nix/store/4ymn5vj324z89qap4nn7nrkrq7a93qgm-qtbase-5.15.3-dev/include/QtCore/qobject.h:47,
                 from /nix/store/4ymn5vj324z89qap4nn7nrkrq7a93qgm-qtbase-5.15.3-dev/include/QtCore/QObject:1,
                 from /build/source/src/daemon/DisplayServer.h:24,
                 from /build/source/src/daemon/XorgDisplayServer.h:24,
                 from /build/source/src/daemon/XorgDisplayServer.cpp:21:
/nix/store/4ymn5vj324z89qap4nn7nrkrq7a93qgm-qtbase-5.15.3-dev/include/QtCore/qstring.h:1236:15: note: declared here
 1236 |     QCharRef &operator=(char c) = delete;
      |               ^~~~~~~~
```

Update: It looks like need to pull [this commit](https://github.com/sddm/sddm/commit/e93bf95c54ad8c2a1604f8d7be05339164b19308).
