From: "GrafBlutwurst" <GrafBlutwurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: Fix check
Date: Mon, 01 Mar 2021 07:23:05 +0000
Message-ID: <114474.c787717423@nixpkgs.nixlore.dev>
In-Reply-To: <114474@nixpkgs.nixlore.dev>
References: <114474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114474#issuecomment-787717423
X-GitHub-Login: GrafBlutwurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus how are you building it? I just stuck the file as of commit https://github.com/NixOS/nixpkgs/commit/0f4d31313d454d2eb58f1c108ceb65fe07cbde3c into a simple shell
```
{ pkgs ? import <nixpkgs> {} }:

let 
sbt = pkgs.callPackage ./sbt.nix { };
in
pkgs.mkShell {
  buildInputs = [
    sbt
  ];
}
```
but it still refuses to build.
