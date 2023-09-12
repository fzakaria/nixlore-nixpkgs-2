From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aeson 1.5 tracking issue
Date: Tue, 12 Sep 2023 23:18:49 +0000
Message-ID: <167859.c1716657959@nixpkgs.nixlore.dev>
In-Reply-To: <167859@nixpkgs.nixlore.dev>
References: <167859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167859#issuecomment-1716657959
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-linter` is still using aeson 1.5:

```
$ NIXPKGS_ALLOW_BROKEN=1 nix shell --impure github:nixos/nixpkgs#nix-linter
error: builder for '/nix/store/iry15ddwhh1nxk68bnxl3641m1alsr6f-aeson-1.5.6.0.drv' failed with exit code 1;
       last 10 log lines:
       >     Ambiguous occurrence ‘scientific’
       >     It could refer to
       >        either ‘B.scientific’,
       >               imported from ‘Data.ByteString.Builder’ at src/Data/Aeson/Encoding/Builder.hs:45:1-35
       >               (and originally defined in ‘Data.ByteString.Builder.RealFloat’)
       >            or ‘Data.Aeson.Encoding.Builder.scientific’,
       >               defined at src/Data/Aeson/Encoding/Builder.hs:138:1
       >    |
       > 68 | encodeToBuilder (Number n) = scientific n
       >    |                              ^^^^^^^^^^
       For full logs, run 'nix log /nix/store/iry15ddwhh1nxk68bnxl3641m1alsr6f-aeson-1.5.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/pnlhysmk7l30vb59rcq5zmklhnsbi5cn-nix-linter-0.2.0.4.drv' failed to build
```
