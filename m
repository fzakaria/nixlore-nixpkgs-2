From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flyctl hangs on startup when run under github-runner
Date: Thu, 25 May 2023 23:39:24 +0000
Message-ID: <233821.c1563633838@nixpkgs.nixlore.dev>
In-Reply-To: <233821@nixpkgs.nixlore.dev>
References: <233821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233821#issuecomment-1563633838
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm curious if github-runner does anything with sandboxing / syscall filtering / resource limiting...
An idea for further debugging (sorry, don't have time to dig into it myself): instead of running fly itself, run a script which dumps the output of `export`, `ulimit -a`, and maybe `readlink /proc/$$/task/*/ns/* | sort -u`
Then try to run fly directly (without the github-runner) in a similar environment - same variables, same limits... the namespaces may be a bit harder to reproduce, but at least you'll know if cgroups limit you in some way.
