From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.0.3 crashes
Date: Fri, 13 Nov 2020 23:28:01 +0000
Message-ID: <103680.c727083270@nixpkgs.nixlore.dev>
In-Reply-To: <103680@nixpkgs.nixlore.dev>
References: <103680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103680#issuecomment-727083270
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anybody finds out how the package can be built with `enableDebugging` (or `keepDebugInfos`), it would be possible to have a look at the `coredump` (identified via `coredumpctl` and displayed via `coredumpctl gdb <PID>`), which hopefully has a stacktrace to narrow down the culprit.

PS: Other things I tried that didn't work:
* Adding `"-DCMAKE_BUILD_TYPE=Debug"` to the `cmakeFlags`.
* Running `nix-build -I nixpkgs=. -E 'import <nixpkgs> {overlays = [(self: super: { stdenv = super.keepDebugInfo super.stdenv; } )];}' -A nextcloud-client` (caused **everything** to be built with `keepDebugInfo`, not just our `nextcloud-client`).
