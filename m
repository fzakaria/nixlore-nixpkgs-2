From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: separateDebugInfo breaks static builds on libs without executables/bin outputs
Date: Sat, 04 Mar 2023 11:23:11 +0000
Message-ID: <219466.c1454705992@nixpkgs.nixlore.dev>
In-Reply-To: <219466@nixpkgs.nixlore.dev>
References: <219466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219466#issuecomment-1454705992
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect a behavior like on darwin where separate debug info is unsupported: setting separateDebugInfo is a noop: no debug info but the build succeeds. This way we can set separateDebugInfo to true without having to think about darwin/static, and we won't have to edit the set of exceptions in dozens of derivations when the next corner case is discovered.

I see two possibilities:
- have the hook unconditionally `mkdir $debug`.  This has the downside of succeeding on wrappers or derivations without compiled stuff where separateDebugInfo makes no sense on any platform
- have the hook detect the presence of a static lib and `mkdir $debug` in this case.

What do you think?
