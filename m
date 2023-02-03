From: "danielmain" <danielmain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p haskellPackages.ghcup fails
Date: Fri, 03 Feb 2023 17:30:55 +0000
Message-ID: <212716.c1416182693@nixpkgs.nixlore.dev>
In-Reply-To: <212716@nixpkgs.nixlore.dev>
References: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-1416182693
X-GitHub-Login: danielmain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same Issue on aarch64-darwin
```
All 44 tests passed (0.00s)

src/lib/Haskus/Utils/Variant.hs:669: failure in expression `fromVariant @Double x'
expected: 
          ... error:
          ... `Double' is not a member of '[Int, String, Int]
          ...
 but got: 
          <interactive>:1133:1: error:
              • Double not found in list:
            ^
                 '[Int, String, Int]
              • In the expression: fromVariant @Double x
                In an equation for ‘it’: it = fromVariant @Double x
          
          <interactive>:1133:1: error:
              • `Double' is not a member of '[Int, String, Int]
              • In the expression: fromVariant @Double x
                In an equation for ‘it’: it = fromVariant @Double x
          
          <interactive>:1133:1: error:
              • Double not found in list:
                 '[Int, String, Int]
              • In the expression: fromVariant @Double x
                In an equation for ‘it’: it = fromVariant @Double x

Examples: 228  Tried: 228  Errors: 0  Failures: 1

```
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(daniel): `"darwin, home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/daniel/.nix-defexpr/channels/nixpkgs`

```
