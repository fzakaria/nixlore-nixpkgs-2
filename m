From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add x86_64-darwin hostPlatform
Date: Wed, 10 Nov 2021 20:34:10 +0000
Message-ID: <145407.c965724352@nixpkgs.nixlore.dev>
In-Reply-To: <145407@nixpkgs.nixlore.dev>
References: <145407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145407#issuecomment-965724352
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Trying this on an M1, I get the following:

```
@cocopommel:~/src/nixpkgs (HEAD) (dbe6e96) ❯ nix-build -A pkgsCross.x86_64-darwin.hello
error: infinite recursion encountered

       at /Users/tristan.gosselin-hane/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:228:14:

          227|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          228|       inherit stdenv;
             |              ^
          229|
(use '--show-trace' to show detailed location information)
@cocopommel:~/src/nixpkgs (HEAD) (dbe6e96) ❯ nix build -f . pkgsCross.x86_64-darwin.hello
error: infinite recursion encountered

       at /Users/tristan.gosselin-hane/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:228:14:

          227|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          228|       inherit stdenv;
             |              ^
          229|
(use '--show-trace' to show detailed location information)
```

I tried using both versions of nix build to make sure I'm building this correctly but I'm guessing there's an actual issue here.
