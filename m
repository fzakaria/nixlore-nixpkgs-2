From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Mon, 09 Nov 2020 10:53:46 +0000
Message-ID: <102962.c723935961@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-723935961
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the main issue is `symlinkJoin`'s behaviour of overwriting `sbin/`. This can be summarized with below code:

Nice, so it's a bug in `symlinkJoin` itself, really!

> 2. Why does `sudo` create a `sbin/ -> bin/` symlink. I did not see a reference in the nix derivation, so maybe that is an artifact of `sudo`'s build scripts that we can do without.

FTR, I also found that some other packages expose the same issue, namely `coreutils` and `cracklib`.

> 3. Why does `postgres` get confused when accessed from `/sbin/postgres`. I haven't tried this, but still, as you said, worth looking.

I already did a quick investigation and found that the function for looking up the extensions control directory (`get_extension_control_directory`) indirectly uses a function [`make_relative_path`](https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=src/port/path.c;h=10e87fbae897b539fc5f44b4ac4b3a65cff50a37;hb=HEAD#l514) which accepts a `my_exec_path` argument which is constructed by [`find_my_exec`](https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=src/common/exec.c;h=78bb486f999a2ca248a04715314ad784481434dd;hb=HEAD#l113). That last one does some symlink trickery which I think is causing the problem. I'll dig into this one and report it to the good PG folks!


> I will spend some time on the main `symlinkJoin` issue later on.

Great, good luck!
