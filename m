From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writeResholve and writeResholveBin
Date: Sat, 18 Sep 2021 19:02:25 +0000
Message-ID: <138442.c922357211@nixpkgs.nixlore.dev>
In-Reply-To: <138442@nixpkgs.nixlore.dev>
References: <138442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138442#issuecomment-922357211
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries. This is pretty good timing. I finally finished the next resholve release and PRed it to nixpkgs this week (#138080), so I've got a few more brain cells to rub together.

I've pushed a stub/draft of this behavior up at https://github.com/abathur/resholve/compare/extract_nix_support_funcs and left comments on the parts that I'm not sure about on the commit: https://github.com/abathur/resholve/commit/1e98669761ecb0d0741a6da0f73c8988b3b5497d 

If you see reasons to hack on it, you can clone it and (hopefully) re-run the tests with `make ci` from the root. If you don't, you should be able to overlay it in to test with something along these lines:

```nix
# pkgs/resholve/default.nix
{ callPackage, lib, fetchFromGitHub }:
let
  src = fetchFromGitHub {
    owner = "abathur";
    repo = "resholve";
    rev = "3a69605d59ad621439c6b058d7b7ac3c0f60f9de";
    hash = "sha256-ptl5MJL7jk8jaOGB6SKBVFm3mypUUsL9T9y9nua0Zn0=";
  };
in callPackage src {}
```

```nix
# packages.nix
inherit (self.callPackage ../pkgs/resholve { })
    resholve resholvePackage resholveScript resholveScriptBin;
```
