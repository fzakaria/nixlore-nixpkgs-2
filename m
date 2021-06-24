From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 19:04:24 +0000
Message-ID: <127863.c867882613@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867882613
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bb2020 maybe this would make more sense as a convenient _builder_ as opposed to a package?
> 
> Even then, though, how do you envision the workflow? I think that might help find the best path forward.

Yes, it is much better. For example, a new package called ~`qmk-builder`~`qmk-shell` that exposes a wrapper to `mkShell`. The shell includes cross compilers (`avr`, `arm`, `teensy`), python packages and `qmk-cli` in its environment so I can descent into a `qmk_firmware` fork and call `qmk build`. But is this doable? If it starts to compile build tools from ground up then it will be worthless for newcomers.
