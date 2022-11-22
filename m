From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6's lrelease and friends look in the wrong place for binaries
Date: Tue, 22 Nov 2022 04:53:17 +0000
Message-ID: <202293.c1323062123@nixpkgs.nixlore.dev>
In-Reply-To: <202293@nixpkgs.nixlore.dev>
References: <202293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202293#issuecomment-1323062123
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you like to try the following patch?

gives:
```
    163 FAILED: src/linguist/lrelease/CMakeFiles/lrelease.dir/__/shared/runqttool.cpp.o
    164 /nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/g++ -DQT_CORE_LIB -DQT_NO_CAST_FROM_ASCII -DQT_NO_CAST_TO_ASCII -DQT_NO_DEBUG -DQT_NO_EXCEPTIONS -DQT_NO_JAVA_STYLE_ITERATORS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_USE_QSTRINGBUILDER -D_LARG
    165 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp:85:88: error: too many decimal points in number
    166    85 |     runQtTool(toolName, arguments, /nix/store/2sr79lcn75bjc6m88jlhl9m3j8hg5dy0-qttools-6.4.1-dev/libexec);
    167       |                                                                                        ^~~~~
    168 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp: In function 'void runInternalQtTool(const QString&, const QStringList&)':
    169 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp:85:36: error: expected primary-expression before '/' token
    170    85 |     runQtTool(toolName, arguments, /nix/store/2sr79lcn75bjc6m88jlhl9m3j8hg5dy0-qttools-6.4.1-dev/libexec);
    171       |                                    ^
    172 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp:85:37: error: 'nix' was not declared in this scope
    173    85 |     runQtTool(toolName, arguments, /nix/store/2sr79lcn75bjc6m88jlhl9m3j8hg5dy0-qttools-6.4.1-dev/libexec);
    174       |                                     ^~~
    175 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp:85:41: error: 'store' was not declared in this scope
    176    85 |     runQtTool(toolName, arguments, /nix/store/2sr79lcn75bjc6m88jlhl9m3j8hg5dy0-qttools-6.4.1-dev/libexec);
    177       |                                         ^~~~~
    178 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp:85:47: error: unable to find numeric literal operator 'operator""sr79lcn75bjc6m88jlhl9m3j8hg5dy0'
    179    85 |     runQtTool(toolName, arguments, /nix/store/2sr79lcn75bjc6m88jlhl9m3j8hg5dy0-qttools-6.4.1-dev/libexec);
    180       |                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    181 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp:85:47: note: use '-fext-numeric-literals' to enable more built-in suffixes
    182 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp:85:80: error: 'qttools' was not declared in this scope
    183    85 |     runQtTool(toolName, arguments, /nix/store/2sr79lcn75bjc6m88jlhl9m3j8hg5dy0-qttools-6.4.1-dev/libexec);
    184       |                                                                                ^~~~~~~
    185 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp:85:94: error: 'dev' was not declared in this scope; did you mean 'div'?
    186    85 |     runQtTool(toolName, arguments, /nix/store/2sr79lcn75bjc6m88jlhl9m3j8hg5dy0-qttools-6.4.1-dev/libexec);
    187       |                                                                                              ^~~
    188       |                                                                                              div
    189 /build/qttools-everywhere-src-6.4.1/src/linguist/shared/runqttool.cpp:85:98: error: 'libexec' was not declared in this scope
    190    85 |     runQtTool(toolName, arguments, /nix/store/2sr79lcn75bjc6m88jlhl9m3j8hg5dy0-qttools-6.4.1-dev/libexec);
    191       |                                                                                                  ^~~~~~~
                                                                                         ^~~~~~~
```
