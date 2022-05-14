From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 14 May 2022 09:47:11 +0000
Message-ID: <169296.c1126681708@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1126681708
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so its a bug in the qtwebengine package, which is looking for `qtwebengineprocess` in the current prefix
(or in the prefix of qtbase)

https://grep.app/search?q=qtwebengineprocess&filter[repo][0]=qt/qtwebengine

[src/core/doc/src/qtwebengine-deploying.qdoc](https://github.com/qt/qtwebengine/blob/dev/src/core/doc/src/qtwebengine-deploying.qdoc)

```
 99 | At runtime, \QWE looks for the \c QtWebEngineProcess executable in
100 | the directory that
101 | QLibraryInfo::location(QLibraryInfo::LibraryExecutablesPath) returns.
102 | For Qt installations, this is \c QTDIR/libexec (Linux) or \c QTDIR\bin
103 | (Windows). The path can be changed by defining a \c qt.conf file, for
104 | example. Alternatively, an executable path can be set as a value of the
105 | \c QTWEBENGINEPROCESS_PATH environment variable. On \macos, \QWE
```

so ...?

```
qtWrapperArgs = [ "--set QTWEBENGINEPROCESS_PATH ${qtwebengine.dev}/libexec/qtwebengineprocess" ];
```
