From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU Screen + Sshd Artifacts
Date: Thu, 06 Oct 2022 21:57:32 +0000
Message-ID: <187597.c1270740314@nixpkgs.nixlore.dev>
In-Reply-To: <187597@nixpkgs.nixlore.dev>
References: <187597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187597#issuecomment-1270740314
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the above overlay does not fix it on my end either

and further testing, shows its not an issue on the screen side, the old screen binary also has the same bug, it might actually be sshd messing up

further testing reveals that my artifacts are due to the terminfo on the remote system
https://github.com/NixOS/nixpkgs/commit/be09e32117d51bae9f05951fbd69c3c530aa03ad broke things

```
$ infocmp | grep tsl --color
        tsl=\E[2$~\E[1$}\E[%i%p1%d`, u6=\E[%i%d;%dR, u7=\E[6n,
```
if the terminfo for xterm has a `tsl=` line, then screen will try to print to the status line, and xterm doesnt handle that properly

https://github.com/mirror/ncurses/commit/7104baa59ff713e8339b3b20edcf4234a5af6200#diff-01544c577762d3308a1d232aa7afc79acf64b9a5057f88a004df82fda89549b7 i think this commit is a fix, where the new feature was stashed in xterm-p371 and xterm was pointed to xterm-p370

https://github.com/mirror/ncurses/commit/8bf8c836fe2c28238adbd62e71f03272efe155ad#diff-01544c577762d3308a1d232aa7afc79acf64b9a5057f88a004df82fda89549b7 and this is where it was originally broken
