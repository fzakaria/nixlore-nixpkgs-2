From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Thu, 25 Jan 2024 18:56:54 +0000
Message-ID: <228051.c1910803579@nixpkgs.nixlore.dev>
In-Reply-To: <228051@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051#issuecomment-1910803579
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benaryorg You can run full type checks using `lib.modules.mergeDefinitions`, e.g.:
```nix
let
  lib = import <nixpkgs/lib>;
in
(
  lib.modules.mergeDefinitions
    [ "some" "option" ]
    (types.attrsOf types.int)
    [
      {
        file = "foo.nix";
        value = { x = "not-an-int"; };
      }
    ]
).mergedValue
```
```
error: A definition for option `some.option.x' is not of type `signed integer'. Definition values:
- In `foo.nix': "not-an-int"
```
