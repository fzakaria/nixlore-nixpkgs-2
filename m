From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Sat, 11 Jul 2026 18:00:02 +0000
Message-ID: <126590.c4948192965@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-4948192965
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#535735 improves performance of finding library paths needed by the ELF executable; Qt has its parallel mechanism for finding plugins and search things.

The performance issue comes from two perspectives:
1. Each wrapper only adds paths, so all processes that descend from them inherit the added paths, despite these being not needed. The reason that patching plasma-workspace improves perf a lot is basically because everything is child process of the workspace.
2. Even without considering the paths inherited from parent process, each Qt program can still add a lot of paths, so the search performance is poor.

Solving 1 requires not using wrappers to add search paths. One possible way is to add a section to the executable that records search paths, and then patch Qt to look at it (e.g. reading from /proc/self/exe or via auxiliary vector); or this can be a separate file to be read like #44047. This solves the path inheritance issue because unlike environment variables these are not inherited

Solving 2 would require implementing a resolution cache mechanism (like #535735) but for Qt plugins and other things that need path searching. It can use the same mechanism to keep information as 1.

Of course, implementing such mechanism is quite involved. So not only we need someone spending time implementing it, we'd likely also want NixOS KDE maintainers to agree with an implementation approach before people start working on it.
