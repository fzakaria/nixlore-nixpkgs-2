From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EKA2L1(Symbian/Ngage emulator)
Date: Sun, 17 Jan 2021 12:55:48 +0000
Message-ID: <109386.c761808047@nixpkgs.nixlore.dev>
In-Reply-To: <109386@nixpkgs.nixlore.dev>
References: <109386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109386#issuecomment-761808047
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kinda tricky, this one. I've patched a few build errors so far, which I will send to upstream. I also had to use a custom installPhase, as the cmake files want to build the dependencies themselves, but fail to install them. The current problem is that when running the executable, it tries to write a log file into the same directory where the binary sits. As the binary sits in the nix store this just fails. I'm not sure what's the best solution here, whether to put the log into home directory or the cwd, the latter involves more patching as eka2l1 changes its cwd to where the binary sits.
