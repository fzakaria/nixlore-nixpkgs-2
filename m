From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: box64 with dynarec fails to run almost anything and without dynarec not much more
Date: Sat, 28 Jan 2023 21:16:26 +0000
Message-ID: <213197.c1407490034@nixpkgs.nixlore.dev>
In-Reply-To: <213197@nixpkgs.nixlore.dev>
References: <213197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213197#issuecomment-1407490034
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 22.11, `box64` works well enough for me to play graphical games.

![image](https://user-images.githubusercontent.com/23431373/215291547-42a06f73-d800-4d1c-8ea1-c0a2ac773fd4.png)

I think the problem might just be that you're running into limitations of `box64` itself. Some applications I wanted to run were just crashing on startup until the latest release.

> doesn't print "Hello"
> It seems I can't run hello with any combinations.

I think this is a problem with how `box64` and `hello` do their text output. Try the following instead:
```sh
BOX64_NOBANNER=0 BOX64_LOG=1 box64 <hello-x86_64>/bin/hello --version
```
This should output some of `box64`'s logs to show that it's running, plus `hello`'s version information.
