From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Sun, 24 Apr 2022 02:03:42 +0000
Message-ID: <127902.c1107685311@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1107685311
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I have a sense for how to do that based on the prior art sprinkled in nixpkgs. I can take the `otool -L` list for the successful build with `/usr/bin/clang` and add an `install_name_tool -add_rpath /path/to/dylib $bin/emacs` one at a time. I'm guessing I should skip the ones that match, but for a few that "match" they seem to be off by very minor versions, and I can't really reconcile how they find those versions, since they seem to use the same abspath. You'll have to forgive me, because I don't really build C/Objc for darwin in general, so if I've made any incorrect or incomplete assumptions, please correct me.
