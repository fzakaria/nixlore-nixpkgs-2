From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Tue, 21 Jul 2020 08:05:24 +0000
Message-ID: <89192.c661703235@nixpkgs.nixlore.dev>
In-Reply-To: <89192@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#issuecomment-661703235
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For who wants to test, with the following `shell.nix`:
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    (pkgs.puredata-with-plugins [ pkgs.gem ])
  ];
}
```
you can run `pd -lib Gem` and then open the examples in /nix/store/63j4zw6y7z58ajm84bxcxw7s75nid18b-gem-unstable-2020-03-26/lib/pd/extra/Gem/ . Most of them have a 'create' message you can click to create the GEM window.
