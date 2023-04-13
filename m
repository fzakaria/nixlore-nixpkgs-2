From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: avoid building under /tmp on darwin
Date: Thu, 13 Apr 2023 16:42:13 +0000
Message-ID: <226033.c1507273652@nixpkgs.nixlore.dev>
In-Reply-To: <226033@nixpkgs.nixlore.dev>
References: <226033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226033#issuecomment-1507273652
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say CMake, since according to https://github.com/qt/qtbase/commit/41aff1cd938457539fd6fd1009a3859de6b78095:

```
Building Qt in a symlinked build directory leads to all kind of issues,
like unnecessary rebuilds, strange compilation errors or already errors
at configure time.
```

It sufficed to remove the check for building Qt 6.4.2 (expect Qt WebEngine), but it's not the case for Qt 6.5.0. Fortunately, we can build it under `/nix/store`, which is not symlinked. Good luck to the Homebrew guys...
