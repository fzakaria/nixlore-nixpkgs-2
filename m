From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.pt2-clone and others hang
Date: Thu, 04 Nov 2021 13:26:38 +0000
Message-ID: <144613.c960924326@nixpkgs.nixlore.dev>
In-Reply-To: <144613@nixpkgs.nixlore.dev>
References: <144613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144613#issuecomment-960924326
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`succeed` has always returned stdout, so then how did that work before? Is it forking a process that keeps the pipe open? That's asking for SIGPIPE in the child, unless it doesn't write anything ever of course. What a mess. Perhaps we should have distinct methods for each use case.
*Maybe* we can force-close the pipe when the command exits? We might need to change it for a socket connection pair though, so we can use a socket `man 2 shutdown`.
