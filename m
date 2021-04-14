From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 15:34:22 +0000
Message-ID: <119376.c819612802@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-819612802
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Nix on macOS use `.so` ELF files, or does it use Mach-O?

The latter.

> Would you suggest Nix just patching the guessing based on the PyQtWebEngine version then?

We could for example hardcode the path to the qtwebengine used to build pyqtwebengine. I'd set [`library_name`](https://github.com/qutebrowser/qutebrowser/blob/85a41de4b54cf3da6ab8c0d41222b76836238536/qutebrowser/misc/elf.py#L319) to a constant string in the patch. Or maybe setting `library_path` to the correct value is even easier.

How does the version parsing work on macOS anyway? You only search for `libQt5WebEngineCore.so*`.
