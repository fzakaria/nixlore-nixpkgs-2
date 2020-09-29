From: "toothbrush" <toothbrush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] asdf-vm: init at 0.7.8, fn-cli: init at 0.5.99
Date: Tue, 29 Sep 2020 07:40:01 +0000
Message-ID: <92924.c700511911@nixpkgs.nixlore.dev>
In-Reply-To: <92924@nixpkgs.nixlore.dev>
References: <92924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92924#issuecomment-700511911
X-GitHub-Login: toothbrush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, in reference to my previous message where i couldn't figure out why i was getting `no such file or directory` while the file was definitely there, that was a case of very bad error reporting.  For context see https://unix.stackexchange.com/questions/18061/why-does-sh-say-not-found-when-its-definitely-there.  The thing is that a precompiled NodeJS binary was being downloaded which simply didn't work on NixOS, because of missing `/lib/...` that most Linuxes provide.

I managed to find a workaround to force `asdf` to recompile NodeJS which i hope will work.  We'll see.  The workaround was found here: https://unix.stackexchange.com/questions/18061/why-does-sh-say-not-found-when-its-definitely-there
