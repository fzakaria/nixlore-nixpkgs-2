From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Sun, 08 May 2022 15:56:46 +0000
Message-ID: <171972.c1120443249@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1120443249
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is expected, environment variables are inherited by child processes by default (see [`exec(3p)`](https://www.man7.org/linux/man-pages/man3/exec.3p.html)). Kitty would have to clean the variables passed to it in the wrapper from the environment the child processes are run – but it has no way to distinguish those from variables from ambient environment. (Or it would have to run the child processes from a different, unwrapped process using some kind of systemd magic like GNOME Terminal does.)

It is one of the main downside of wrappers and I would argue that we might want to choose alternative methods like hardcoding the paths in source code to avoid this behaviour.

Similar issue exists for window managers and other shells, unless they also do the systemd trickery.
