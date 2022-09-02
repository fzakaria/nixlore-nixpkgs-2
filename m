From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Fails to register service workers breaking web views
Date: Fri, 02 Sep 2022 00:20:30 +0000
Message-ID: <188222.c1234935065@nixpkgs.nixlore.dev>
In-Reply-To: <188222@nixpkgs.nixlore.dev>
References: <188222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188222#issuecomment-1234935065
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just went and tested again in case I missed something and it appears that the issue may have been running two separate instances of VS Code at the same time. I had always been executing my `nix run nixpkgs#vscode` from *within* the VS Code terminal. That would make the issue happen every time.

I tried quitting all VS Code instances and running `nix run nixpkgs#vscode` from iTerm2 and, perhaps unsurprisingly, it worked perfectly well!

I'll be closing this issue as the problem was due to running two different instances of VS Code and *not* about NixPkgs' build of VS Code.
