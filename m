From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake: Set CMAKE_OSX_ only on Darwin?
Date: Wed, 19 Aug 2020 17:45:49 +0000
Message-ID: <94952.c676568422@nixpkgs.nixlore.dev>
In-Reply-To: <94952@nixpkgs.nixlore.dev>
References: <94952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94952#issuecomment-676568422
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use a Nix conditional? It should spare at least the Darwin rebuilds if done right.

That will probably work, but splitting the setup hook could be a little tricky. We'd need two setup hooks - one for all systems, and one for darwin (and maybe even one for linux for consistency). It would definitely be better for issues like these in the future, but I'm always a little hesitant to rework some of the Bash logic given its brittleness.
