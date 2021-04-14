From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 17:43:21 +0000
Message-ID: <119376.c819699610@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-819699610
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does the version parsing work on macOS anyway? You only search for `libQt5WebEngineCore.so*`.

It does not, the parser only understands ELF anyways. It could fallback to essentially grepping the entire file (instead of just the ELF text section) but that's 123 MB on my system, so this will take a bit of time (slowing down qutebrowser's startup).

On macOS the fallback logic is used, which is usually fine because it works with the prebuilt .dmg/.app releases. But with Nix on macOS, I'd break even if the path in `elf.py` was correct.

> We could for example hardcode the path to the qtwebengine used to build pyqtwebengine. I'd set [`library_name`](https://github.com/qutebrowser/qutebrowser/blob/85a41de4b54cf3da6ab8c0d41222b76836238536/qutebrowser/misc/elf.py#L319) to a constant string in the patch. Or maybe setting `library_path` to the correct value is even easier.

I assume that path isn't constant though? You'd then need to update it at least for every QtWebEngine package version change?
