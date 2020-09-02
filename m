From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Wed, 02 Sep 2020 19:53:23 +0000
Message-ID: <95536.c685961280@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-685961280
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra i'm not on beta or don't have `nix develop` enabled on my nix installation so I couldn't tell you.

According to the comment to the line you linked
```cpp
/* Given an existing derivation, return the shell environment as
   initialised by stdenv's setup script. We do this by building a
   modified derivation with the same dependencies and nearly the same
   initial environment variables, that just writes the resulting
   environment to a file and exits. */
```

It might be similar since it's ultimately "building" the derivation; whereas the _mkShell_ fails to build (on purpose).
This would allow a runtime-closure query as opposed to compile-closure.

I think @Infinisil approach is quite elegant; my only concern is documentation and exposing it through a more friendly UI in the CLI.
