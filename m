From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Tue, 10 May 2022 21:22:39 +0000
Message-ID: <172395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/172133

Pinging people expressed interest in 172133: @teto @vcunat @Artturin

This is quite a disappointment. autoconfCache makes ./configure script to skip checks, but overall actually slows down build. If I pass variables in environment, it becomes 42 seconds versus 17 of status-quo (12 of which is ./configure; sigh); passing variables on command line makes ./configure hang for almost a minute before it starts printing `checking ...` lines. Looks like its parsing of command line invokes `O(n^2)` behavior or something like that.

So clearly idea of "pre-seed as much variables as you can think of" did not work. I'll see whether I can win anything if I skip gnulib part.

Probably thing is that every new variable in environment slows `getenv()` down.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172395
base-commit: da834a289d7fee2fe94fe811574d4b8cac263cfd
