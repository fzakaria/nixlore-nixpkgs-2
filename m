From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CSGO and other 3d games broken in Steam by commit ...
Date: Sat, 13 Jun 2020 22:04:40 +0000
Message-ID: <90229.c643684047@nixpkgs.nixlore.dev>
In-Reply-To: <90229@nixpkgs.nixlore.dev>
References: <90229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90229#issuecomment-643684047
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this, so it's going to be tricky to debug by myself.
I've got an nvidia card in my machine.

However, it's easy to build the runtime directory from before and after that change and diff it, which is what I should have done in that PR (oops).

There's a lot of differences that look quite suspicious. In fact, it looks like I messed up and grabbed the wrong upstream runtime tarball entirely.
The main difference is that previously, there was `/usr`, and the new runtime... yeah, it doesn't have a `/usr` directory at all. I'm surprised it worked at all.

If switching to the correct runtime tarball fixes it with no additional work, that would be great. As above, I can't repro these issues locally, so I'll need help to see if that fixes it.

A commit switching to what I _think_ is the right artifact is here: https://github.com/euank/nixpkgs/commit/71b8215b0c777dca279e25c396de01a1052f3d08

After that change, there's far fewer differences between the old working setup and the new runtime folder.
The main one that looks like it may be of note is:

```
Only in old/usr/lib/x86_64-linux-gnu/dri: i915_dri.so
Only in old/usr/lib/x86_64-linux-gnu/dri: nouveau_dri.so
Only in old/usr/lib/x86_64-linux-gnu/dri: nouveau_vieux_dri.so
...
Only in old/usr/lib/x86_64-linux-gnu: mesa
Only in old/usr/lib/x86_64-linux-gnu: xorg
```

However, other than those, it's a lot more similar!

To test that commit locally, you can close steam and then run the following:

```
$ nix-build https://github.com/euank/nixpkgs/archive/71b8215b0c777dca279e25c396de01a1052f3d08.tar.gz -A steam -o test-steam
$ ./test-steam/bin/steam
# See if everything works
```

I'm not certain that'll fix it. If it doesn't, I'll make a PR to revert my previous change, and then figure out how to properly use valve's packaged runtime separately.

Can one of you check if the above commit does fix the issue you're running into? If not, more detailed information would help me dig into this further, most notably whether there's any debug output if you run the game from a terminal (I think `steam-run` lets you do that?)
