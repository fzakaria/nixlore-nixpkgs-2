From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Buildstream (1 and 2)
Date: Wed, 30 Oct 2024 21:25:55 +0000
Message-ID: <248000.c2448416916@nixpkgs.nixlore.dev>
In-Reply-To: <248000@nixpkgs.nixlore.dev>
References: <248000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248000#issuecomment-2448416916
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's true. I did have a go at packaging, but I've run into an issue where the `buildPythonApplication` function tries to load `libfuse` during the `fixupPhase`, and it's not available, because the wrapped executable with `libfuse` in `$LIBRARY_PATH` isn't around.
