From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Thu, 12 Jan 2023 18:33:22 +0000
Message-ID: <192086.c1380841584@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1380841584
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe use `$out/.bin-unwrapped/` as the directory to keep the relative paths working, while not polluting the original bin directory?

The problem arises when a program tries to save/show its path to be restarted later, For instance by printing their name in
```
$ programA --help
Run
/nix/store/…/.unwrapped-bin/programA hello
```
Or sometimes some music programs are doing something like that, where program A gives to B its path `$out/.unwrapped/programA`, program A quits, program B restarts program A using `$out/.unwrapped/programA`… and crashes. I also remember some similar issues with webapps installed in chromium that would create a desktop file whose entry points to the unwrapped version of chromium. In that cases the wrapping would be removed when restarting the program.
