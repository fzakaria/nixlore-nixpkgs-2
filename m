From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Fix hash mismatch on aarch64-darwin
Date: Wed, 13 Sep 2023 17:25:35 +0000
Message-ID: <254994.c1718032802@nixpkgs.nixlore.dev>
In-Reply-To: <254994@nixpkgs.nixlore.dev>
References: <254994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254994#issuecomment-1718032802
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-pretech-url [--unpack]` seems not to work correctly with this one.
```console
$ nix-build -E "with import <nixpkgs> {}; fetchzip {url = "https://storage.googleapis.com/dart-archive/channels/stable/release/3.1.0/sdk/dartsdk-macos-arm64-release.zip"; sha256 = lib.fakeSha256; }"
this derivation will be built:
  /nix/store/0slxy8m0qwrjnphc2sm1h8h62gahlyy0-source.drv
resolved derivation: '/nix/store/0slxy8m0qwrjnphc2sm1h8h62gahlyy0-source.drv' -> '/nix/store/pivbxzsz9yjj61aj2faw0izc3ixfkcg5-source.drv'...
building '/nix/store/pivbxzsz9yjj61aj2faw0izc3ixfkcg5-source.drv'...

trying https://storage.googleapis.com/dart-archive/channels/stable/release/3.1.0/sdk/dartsdk-macos-arm64-release.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  197M  100  197M    0     0  99.9M      0  0:00:01  0:00:01 --:--:-- 99.9M
unpacking source archive /build/dartsdk-macos-arm64-release.zip
error: hash mismatch in fixed-output derivation '/nix/store/pivbxzsz9yjj61aj2faw0izc3ixfkcg5-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-EzZOWU/yFQJLjX8ukwhUrWs6Vj4QJ5oVQc5KDC66dTc=
error: build of '/nix/store/0slxy8m0qwrjnphc2sm1h8h62gahlyy0-source.drv' failed
```
