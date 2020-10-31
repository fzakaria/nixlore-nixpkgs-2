From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure of LLVM build from source (missing zlib module)
Date: Sat, 31 Oct 2020 18:16:17 +0000
Message-ID: <102195.c719969050@nixpkgs.nixlore.dev>
In-Reply-To: <102195@nixpkgs.nixlore.dev>
References: <102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102195#issuecomment-719969050
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had thought of one possible cause of this.

I can see in my build output, that there is a bunch of Python38 packages queued up for compilation. However, LLVM always gets built ahead of it. In case of the hydra system, if it had Python get built first, it would allow LLVM to continue successfuly. This way the issue went undetected until now.

I have an idea for a solution: edit the LLVM packages to explicitly ask for the appropriate Python module. Unfortunately, I only know just enough Nix to declare a configuration. I have no idea how to write a package modification.
