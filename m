From: "lechner" <lechner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Wed, 03 Feb 2021 17:43:43 +0000
Message-ID: <111687.c772694125@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-772694125
X-GitHub-Login: lechner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the cycle in 4.6.0 appears to involve a reference from the library files to the header files

Isn't it just Libtool's `.la` file?

Edit: Actually, I just spotted this in Lintian's output:
```
I: libwolfssl24: file-references-package-build-path usr/lib/x86_64-linux-gnu/libwolfssl.so.24.3.0
```
The tag description is [here](https://lintian.debian.org/tags/file-references-package-build-path.html).
