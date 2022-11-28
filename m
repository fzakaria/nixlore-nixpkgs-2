From: "seghers" <seghers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightburn: 1.2.01 -> 1.4.05
Date: Mon, 28 Nov 2022 01:41:15 +0000
Message-ID: <194779.c1328416494@nixpkgs.nixlore.dev>
In-Reply-To: <194779@nixpkgs.nixlore.dev>
References: <194779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194779#issuecomment-1328416494
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.2.04 Does not launch for me

```
/nix/store/f5p2bhvzh0al884vd6bbymny18n41pvq-lightburn-1.2.04/bin/.LightBurn-wrapped: symbol lookup error: /nix/store/f5p2bhvzh0al884vd6bbymny18n41pvq-lightburn-1.2.04/bin/.LightBurn-wrapped: undefined symbol: _ZdlPvm, version Qt_5

```

I don't know but I found this:
https://stackoverflow.com/questions/53022608/application-crashes-with-symbol-zdlpvm-version-qt-5-not-defined-in-file-libqt

```
I had the same issue with Qt 5.11.2 from KDE Neon. But no problem with the official Qt 5.11.2 SDK.

If I add this flag to the project: QMAKE_CXXFLAGS += "-fno-sized-deallocation", eveything works again.

I believe that if you compile your program as c++14 or above, the code will try to do a sized deallocation. Because compiling with -std=c++11 doesn't cause this issue.
```
