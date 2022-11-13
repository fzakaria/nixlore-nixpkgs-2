From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug]: `pkgs.man` is attempting to output bold characters even when its output is not a tty
Date: Sun, 13 Nov 2022 16:41:07 +0000
Message-ID: <200753.c1312772292@nixpkgs.nixlore.dev>
In-Reply-To: <200753@nixpkgs.nixlore.dev>
References: <200753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200753#issuecomment-1312772292
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `"--with-col=col"` to the `configureFlags` in `pkgs/tools/misc/man-db/default.nix` solves this issue; however, because `col` is not available in the check environment, the tests fail.

Hence I am unsure how to proceed.
