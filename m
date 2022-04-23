From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 23 Apr 2022 21:18:29 +0000
Message-ID: <169296.c1107650988@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1107650988
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These "Generating" parts don't.

thx for confirm

i just dont see any signs of parallel-processing in https://code.qt.io/cgit/qt/qtbase.git/tree/src/tools/moc
can you please add `ninjaFlags = [ "-d" "explain" ];` to your `qtbase.nix` and post some output?
and/or can you post some of your `ps -eHF` process tree while moc is running?

~~edit: seems like this is caused by cmake ... in that case, add `cmakeFlags = [ "--debug-output" ];` to `qtbase.nix`~~
edit: no, the `[x/y]` progress is from ninja. cmake has `[x%]` progress

edit: not this is probably an upstream bug, and should not block this PR
maybe a buggy [cmake macro](https://cmake.org/cmake/help/latest/prop_tgt/AUTOMOC.html)?
