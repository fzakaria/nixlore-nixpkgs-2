From: "jmoh932" <jmoh932@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua5_1, luajit and original luajit behave differently
Date: Mon, 05 Sep 2022 02:50:29 +0000
Message-ID: <189689.c1236494261@nixpkgs.nixlore.dev>
In-Reply-To: <189689@nixpkgs.nixlore.dev>
References: <189689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189689#issuecomment-1236494261
X-GitHub-Login: jmoh932
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, don't have much free time to read all the resources.

Let's see how the issue infects daily development work.

* issue 1, after I've done a few relating lua script development. There is some code such as `require "mypkg"`, and the expecting loading file is `mypkg/init.lua`. Testing with nix-shell + lua5_1 will pass, but still could not be interpreted by downloaded original lua 5.1 without any additional configuration.
* issue 3, obviously, if I just get luajit with nix-shell, and do nothing about configuration. The command `luajit ./main.lua` will surely failed. But weird, the `./main.lua` was just tested by me with the luajit of the OS hosted one. With both same luajit version number, and both same zero configuration.

And of course, with correcting `LUA_PATH` env, this issue could be nonsense. But I don't think some logically unnecessary configurations is good idea for libraries to be portable and maintaining.
