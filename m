From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-bat: init at unstable-2022-11-10
Date: Tue, 10 Oct 2023 02:04:01 +0000
Message-ID: <259511.c1754204836@nixpkgs.nixlore.dev>
In-Reply-To: <259511@nixpkgs.nixlore.dev>
References: <259511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259511#issuecomment-1754204836
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had thought about something like that previously, too when it was getting tedious to create PRs and watching the themes folder fill up with these themes. Is there an example of a package similar to that style of combining multiple derivations into a single package output?

pseudo code

```
themes = [ "something" ];
validThemes = [ "something" "something1" ]
srcSomething = ...
srcSomething1  = ...

checkListOfEnum validThemes themes

installPhase = lib.optionalString (lib.elem "something" themes) ''
  cp ${srcSomething}/Catppuccin-${variant}.tmTheme" $out/bat-Catpuccin-${variant}.tmTheme
 '' + lib.optionalString (lib.elem ...) ''
 '' ...
```

The default could be all of the themes if they're just a few kB per

The more comple ones like the gtk one should stay separate.
