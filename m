From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket 8.0 CS: Can't build executables
Date: Thu, 04 Mar 2021 18:26:22 +0000
Message-ID: <114993.c790830010@nixpkgs.nixlore.dev>
In-Reply-To: <114993@nixpkgs.nixlore.dev>
References: <114993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114993#issuecomment-790830010
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue on NixOS unstable 21.05pre273435.0aeba64fb26.
```
cd $(mktemp -d)
touch main.rkt
nix run nixpkgs.racket -c raco exe --cs main.rkt
```

```
[davidak@gaming:/tmp/tmp.1E5cLDzj49]$ nix run nixpkgs.racket -c raco exe --cs main.rkt
[1 copied (644.4 MiB), 160.0 MiB DL]
find-exe: can't find Racket executable for variant cs
  context...:
   /nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/collects/compiler/embed.rkt:1445:0: create-embedding-executable
   /nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/pkgs/compiler-lib/compiler/commands/exe.rkt:100:0
   body of "/nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/pkgs/compiler-lib/compiler/commands/exe.rkt"
   /nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/collects/raco/raco.rkt:41:0
   body of "/nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/collects/raco/raco.rkt"
   body of "/nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/collects/raco/main.rkt"
```
