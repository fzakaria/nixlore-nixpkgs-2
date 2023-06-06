From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lagrange: 1.16.2 -> 1.16.3"
Date: Tue, 06 Jun 2023 17:48:17 +0000
Message-ID: <236316.c1579206034@nixpkgs.nixlore.dev>
In-Reply-To: <236316@nixpkgs.nixlore.dev>
References: <236316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236316#issuecomment-1579206034
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to ignore error with `-Wno-implicit-function-declaration`, but it fails anyway:
```sh
lagrange> /tmp/nix-build-lagrange-1.16.3.drv-0/source/src/ui/text_terminal.c:134:31: error: too few arguments to function call, expected 3, have 2
lagrange>     init_Text(&d->base, render);
lagrange>     ~~~~~~~~~                 ^
lagrange> /tmp/nix-build-lagrange-1.16.3.drv-0/source/src/ui/text.h:55:9: note: 'init_Text' declared here
lagrange> void    init_Text               (iText *, SDL_Renderer *, float documentFontSizeFactor);
lagrange>         ^
lagrange> /tmp/nix-build-lagrange-1.16.3.drv-0/source/src/ui/text_terminal.c:152:8: error: conflicting types for 'new_Text'
lagrange> iText *new_Text(SDL_Renderer *render) {
lagrange>        ^
lagrange> /tmp/nix-build-lagrange-1.16.3.drv-0/source/src/ui/text.h:52:9: note: previous declaration is here
lagrange> iText * new_Text                (SDL_Renderer *render, float documentFontSizeFactor);
lagrange>         ^
lagrange> 2 errors generated.
```
