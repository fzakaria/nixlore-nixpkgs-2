From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Tue, 04 Oct 2022 08:59:41 +0000
Message-ID: <189582.c1266626371@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1266626371
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I ran into more issues. One is that a shebang #!/.../bin/lua doesn't work for us, because our lua is a shell script wrapper, and Darwin requires that a shebang point to an actual binary.

This is an old known issue and it was the original reason for marking sile as broken on Darwin but https://github.com/NixOS/nixpkgs/pull/172749 should have fixed this. @stephank could you test whether https://github.com/NixOS/nixpkgs/pull/172749 actually did something - test whether creating a `lua.withPackages(ps: with ps; [ ])` creates a binary wrapper or not?
