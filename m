From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Wed, 08 Dec 2021 05:02:05 +0000
Message-ID: <95831.c988500963@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-988500963
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the new version of rstudio-server building based on the updated rstudio derivation. A couple of pain points

The rstudio-server service doesn't work, you have to use the rserver binary directly. This is probably the best we can do for non-nixOS systems.

rserver as far as I can tell requires a few system directories that need to be writeable. I never noticed this before because my systems had those directories around from non-nix installs of rstudio server. the directories in question are
- /var/run/rstudio-server (this needs to have global write with the sticky bit set according to rserver, but ostensibly this location can be changed with the `--server-data-dir` flag)
- /var/lib/rstudio-server (needs some write permissions, not sure if it needs to be global, but as far as I can tell this cannot be moved to another directory)

so a user wanting to run rstudio-server would run
`sudo mkdir /var/run/rstudio-server && sudo chmod a+wt /var/run/rstudio-server`
`sudo mkdir /var/lib/rstudio-server && sudo chmod a+wt /var/lib/rstudio-server`

once, and then to launch the server the user would run

`rserver --auth-none 1`

possibly in the background.

If anyone has any clever ideas to avoid the global directories I'd welcome a contribution. We could probably patch the CMake files or the c++ source code to override these default locations and point them elsewhere, not sure where, I think write perms within the nix store is a no-go, if we can't think of a sensible default, an upstream PR to add an argument to move the /var/lib/rstudio-server location might be possible.
