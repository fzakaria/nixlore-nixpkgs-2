From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang fails to build a shared library with atomics on linux
Date: Mon, 22 Jun 2020 15:14:43 +0000
Message-ID: <91285.c647582211@nixpkgs.nixlore.dev>
In-Reply-To: <91285@nixpkgs.nixlore.dev>
References: <91285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91285#issuecomment-647582211
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libatomic shouldn't be needed if your hardware has native. But when you do (on armv6l), I'm not sure if you can just use GCC's libatomic, since the compiler is different. It looks like compiler-rt does provide the same thing as libatomic, but we need to enable it with some flags for armv6l.
