From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Fri, 25 Mar 2022 16:55:05 +0000
Message-ID: <165636.c1079216766@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1079216766
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The override can be done "in place" as shown in [this comment](https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078591619) so that is probably the "simplest" option here.

I tried this and [updated my gist](https://gist.github.com/Ashe/c5b479ff9ddb491125cdcb7deb5036cc) to show how I had a go at it. It compiled the drivers, but it still tried to recompile things like webkitgtk which I assume is my for my browser.

Some questions / notes:
* If I implement what was suggested in that comment, where do I actually substitute the source of the package with the `main` branch of `mesa`? I had a go at this in my gist but maybe I did it wrong?
* I need to `override` my `driDrivers = [];` because otherwise I get the error:
```
meson.build:180:2: ERROR: Problem encountered: Mesa's main branch no longer has any "classic" drivers, use the "amber" branch instead.
```
* Do I need to override both `package` and `package32` if I'm on a 64 bit machine? Compiling `mesa` took a lot longer this time because I was doing it twice, so I wanted to check how important that is.

Thank you for helping me so far, and I hope anyone else searching for the infamous `mesa-git` on nixos finds this thread useful.
