From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.postcss-cli: fix execution of binary
Date: Wed, 14 Jul 2021 12:46:14 +0000
Message-ID: <130027.c879860383@nixpkgs.nixlore.dev>
In-Reply-To: <130027@nixpkgs.nixlore.dev>
References: <130027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130027#issuecomment-879860383
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that section. I could probably successfully write a test for a "normal" package.
However this is a Node package, where the list of packages is in `pkgs/development/node-packages/node-packages.json`, the automatically generated package definitions are in `pkgs/development/node-packages/node-packages.nix` and my override is in `pkgs/development/node-packages/default.nix`. I could probably add
```nix
passthru.tests = {
  simple-execution = callPackage ./tests.nix { };
};
```
to the override but where would I put `test.nix`? Putting it in `pkgs/development/node-packages/` seems very wrong as there are no other tests there. I could probably inline the tests but I don't think it's done like that anywhere else, is it?
