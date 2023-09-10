From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodiPackages is not extensible
Date: Sun, 10 Sep 2023 09:42:31 +0000
Message-ID: <254364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254364
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm currently trying to use a locally defined kodi package. Based on:
https://nixos.wiki/wiki/Overlays#Overriding_a_package_inside_a_scope
and
https://github.com/NixOS/nixpkgs/blob/2d1fbe6294441ad22f4d1ed354ee3c0dc0402fd1/lib/customisation.nix#L259

I expected to be able to do something close to
```
   myKodiPackages = pkgs.kodiPackages.overrideScope'
       (self: super: { my-package = ./callPackage ./my-package.nix { }; });
```
But this fails with `error: attribute 'overrideScope' missing`.

Digging in the source code, I'm wondering whether this is linked to the way the scope is created:
Kodi uses `newScope` directly ([here](https://github.com/NixOS/nixpkgs/blob/b0d76c306b876e5da14dacbf452cc8baf9bbfdc4/pkgs/top-level/kodi-packages.nix#L14)) while other packages use the wrapper function `makeScope` ([like coq](https://github.com/NixOS/nixpkgs/blob/2ff96cc899c4e0d9af4261583a571ae68775bc98/pkgs/top-level/coq-packages.nix#L168)).

Before digging any further, I wanted to make sure whether this might have been intentional, and to ask how you usually go with local declaration of kodi packages.

Thank you

### Notify maintainers

(Hopefully the notification is not too wide!)
@aanderse
@cpages
@edwtjo
@minijackson
@peterhoeg
@sephalon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254364
