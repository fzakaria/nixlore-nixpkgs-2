From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.pt2-clone and others hang
Date: Thu, 04 Nov 2021 13:46:12 +0000
Message-ID: <144613.c960964286@nixpkgs.nixlore.dev>
In-Reply-To: <144613@nixpkgs.nixlore.dev>
References: <144613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144613#issuecomment-960964286
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've skipped a few steps here. The reason to do so is we can force the shutdown in-band, without risking the loss of buffered data.
Perhaps a hackier way to achieve this is to have a process that behaves like `cat` until it sees a specific string in its input, and then exits before writing that input to its output. Iirc linux `man 2 write` is atomic up to 4kb, so interleaving (invaliding the special string) shouldn't be an issue.

Or we could just use this of course https://docs.microsoft.com/en-us/windows/win32/api/namedpipeapi/nf-namedpipeapi-disconnectnamedpipe :trollface: 
Or maybe I'm just an idiot who doesn't know the obvious way to shut down a pipe on unix.
