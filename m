From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake: Set CMAKE_OSX_ only on Darwin?
Date: Wed, 19 Aug 2020 22:03:21 +0000
Message-ID: <94952.c676746182@nixpkgs.nixlore.dev>
In-Reply-To: <94952@nixpkgs.nixlore.dev>
References: <94952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94952#issuecomment-676746182
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think just adding if [ "$(uname)" = Darwin ] on the CMake setup-hook is probably the easiest fix.

I kinda like that idea as it's simple and minimal. Though that might cause problems for cross-builds (if that even works between e.g. Darwin and Linux)? Would be nice if there would be an environment variable available in the Nix build for this (both with and without sandboxing).

> That will probably work, but splitting the setup hook could be a little tricky.

Yeah, I guess merging the common parts is the most tricky part. One option could be to add scripts for Linux and Darwin that set and export an environment variable and then source `setup-hook.sh`? Or I guess we could use Nix conditionals if we change `setup-hook.sh;` to a Nix expression like `writeText` (but that would likely be less optimal as it won't be recognized as a shell script if we cannot somehow read the content of `setup-hook.sh` and interpret it as text with Nix expressions).
