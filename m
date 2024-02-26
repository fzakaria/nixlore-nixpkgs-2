From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to access clang tools in clangStdenv
Date: Mon, 26 Feb 2024 17:52:53 +0000
Message-ID: <214945.c1964759161@nixpkgs.nixlore.dev>
In-Reply-To: <214945@nixpkgs.nixlore.dev>
References: <214945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214945#issuecomment-1964759161
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another point: Right now, packages using C++20 modules do not build by default, and simply errors out. This is because `clang-scan-deps` shipped in the clang package is unwrapped, and cannot find standard library headers. The only one usable is from `clang-tools`, which the executables are inaccessible from `PATH` since clang executables take over. For nix package using C++20 modules to be usable, `clang-scan-deps` needs to be wrapped.

I think it would be reasonable to make them either wrapped by default in clang, or let `clang-tools` by prioritized over clang's packages or make clang not ship any tools by default. Either of those three solution would make C++20 modules and LSP to finally work out of the box. 

Since a working wrapped clang-tools are becoming required to build some packages, I would recommend making those from the stdenv wrapped by default, and allow users to override it with `clang-tools-unwrapped` if needed.
