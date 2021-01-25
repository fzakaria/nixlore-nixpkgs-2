From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: separate enabling of xmonad-contrib and xmonad-extras
Date: Mon, 25 Jan 2021 16:14:33 +0000
Message-ID: <110789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110789
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cannot use the git versions of xmonad and xmonad-contrib due to xmonad-extras not being frequently updated.
It also contains extras that users may not need when using xmonad.



### Steps to reproduce

```nix
services.xserver.windowManager.xmonad = {
  enable = true;
  enableContribAndExtras = true;
  haskellPackages = pkgs.haskellPackages.extend (pkgs.haskell.lib.packageSourceOverrides {
    xmonad = pkgs.fetchFromGitHub {
       owner = "xmonad";
       repo = "xmonad";
       rev = "56b0f850bc35200ec23f05c079eca8b0a1f90305";
    };
    xmonad-contrib = pkgs.fetchFromGithub {
       owner = "xmonad";
       repo = "xmonad-contrib";
       rev = "b8ac9804fce2db643faa19c909e6560f7e65944b";
    };
    xmonad-extras = pkgs.fetchFromGitHub {
       owner = "xmonad";
       repo = "xmonad-extras";
       rev = "c4f51c0ff259692cfb617b2a3aea1432629a78c3";
    };
  });
};
```
results in

```
XMonad/Prompt/MPD.hs:189:6: error:
    • Couldn't match type ‘X ComplFunction’
                     with ‘String -> IO [String]’
      Expected type: ComplFunction
        Actual type: X ComplFunction
    • Possible cause: ‘historyCompletionP’ is applied to too many arguments
      In the third argument of ‘mkXPrompt’, namely
        ‘(historyCompletionP (showXPrompt (MPDPrompt "Search: ") ==))’
      In a stmt of a 'do' block:
        mkXPrompt
          (MPDPrompt "Search") xp
          (historyCompletionP (showXPrompt (MPDPrompt "Search: ") ==))
          (\ s
             -> do io
                     $ runMPD
                         $ do clear
                              ....
                   return ())
      In the expression:
        do mkXPrompt
             (MPDPrompt "Search") xp
             (historyCompletionP (showXPrompt (MPDPrompt "Search: ") ==))
             (\ s
                -> do io $ runMPD $ ...
                      ....)
    |
189 |     (historyCompletionP (showXPrompt (MPDPrompt "Search: ") ==))
    |      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
- system: `0`
 - host os: `Linux 5.10.9-zen1, NixOS, 21.03.20210123.fcef64c (Okapi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `""`
 - channels(fortuneteller2k): `""`
 - nixpkgs: `0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110789
