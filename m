From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: avoid unnecessary dependency on texlinks
Date: Sun, 26 Mar 2023 00:02:15 +0000
Message-ID: <222323.c1483951367@nixpkgs.nixlore.dev>
In-Reply-To: <222323@nixpkgs.nixlore.dev>
References: <222323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222323#issuecomment-1483951367
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried cross-compiling texlive.bin.core for aarch64-linux on x86_64-linux, which fails ([log](https://gist.github.com/apfelkuchen6/9df2eee678428c897a5f0599f7e339e9)). It also fails on the previous commit [a53bfc0](https://github.com/NixOS/nixpkgs/commit/a53bfc01dc0e3584f72d169477fbe2c86cc41dbe) ([log](https://gist.github.com/apfelkuchen6/3e762f30dfc54b8cb4e09064c2e6d3b7)), but far later in the build. It works with 22.11 (texlive-2021).

I gather the problem is that the call to `himktables`, which generates `hitables.c`, fails? It's pretty safe to say that this PR is unrelated to that. At best, the PR changes the dependency order, but functionally speaking it's a no-op, we are running the same code as before.

(Re `texlive.combine` not cross-compiling, that's right. Formats are essentially memory dumps, with no facility for generating the dump for a different architecture. That I know of, at least. But the binaries can be cross-compiled, in principle, and that's nice actually given the size of `bin.core`.)
