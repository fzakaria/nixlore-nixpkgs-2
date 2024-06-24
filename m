From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p haskellPackages.ghcup fails
Date: Mon, 24 Jun 2024 16:01:53 +0000
Message-ID: <212716.c2186913092@nixpkgs.nixlore.dev>
In-Reply-To: <212716@nixpkgs.nixlore.dev>
References: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-2186913092
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run in the issue as well  
```
$ NIXPKGS_ALLOW_BROKEN=1 nix-shell -p haskellPackages.ghcup
...
Warning: Text.Libyaml: could not find link destinations for: 
        - Text.Libyaml.formatOptionsRenderTags
        - Text.Libyaml.TagRender
error: builder for '/nix/store/0sa3ha03nz2w7v82slis5idpscgp86j6-haskus-utils-variant-3.4.drv' failed with exit code 1;
       last 10 log lines:
       > [1 of 3] Compiling EADT             ( src/tests/EADT.hs, dist/build/tests/tests-tmp/EADT.o )
       >
       > src/tests/EADT.hs:33:1: error: [GHC-15172]
       >     • Pattern synonyms do not support linear fields (GHC #18806):
       >         a %1 -> EADT xs %1 -> EADT xs
       >     • In the declaration for pattern synonym ‘Cons’
       >    |
       > 33 | eadtPattern 'ConsF "Cons"
       >    | ^^^^^^^^^^^^^^^^^^^^^^^^^
       > [2 of 3] Compiling Variant          ( src/tests/Variant.hs, dist/build/tests/tests-tmp/Variant.o )
       For full logs, run 'nix-store -l /nix/store/0sa3ha03nz2w7v82slis5idpscgp86j6-haskus-utils-variant-3.4.drv'.
error: 1 dependencies of derivation '/nix/store/zk42xbkzdd9f260zajxj6m42jhklb1b2-ghcup-0.1.22.0.drv' failed to build
```

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.05 (Uakari), 24.05.1409.cc54fb41d137`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
