From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pg_ed25519: init at 0.2
Date: Thu, 04 Jun 2020 12:04:01 +0000
Message-ID: <89478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89478
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add PostgreSQL extension for signing and verifying ed25519 signatures.

###### Things done

The extension is packaged in the same way other PostgreSQL extensions are packaged.

I tested that everything works as expected with the following vectors (all queries result in `true`):
```sql
CREATE EXTENSION "pg_ed25519";

-- GOOD SIGNATURE
SELECT ed25519.verify
  ( '\x4284abc51bb67235' :: bytea
  , '\xd6addec5afb0528ac17bb178d3e7f2887f9adbb1ad16e110545ef3bc57f9de2314a5c8388f723b8907be0f3ac90c6259bbe885ecc17645df3db7d488f805fa08' :: bytea
  , '\xf81fb54a825fced95eb033afcd64314075abfb0abd20a970892503436f34b863' :: bytea
  ) = true;

-- BAD SIGNATURE: BAD MESSAGE
SELECT ed25519.verify
  ( '\x0000000000000000' :: bytea
  , '\xd6addec5afb0528ac17bb178d3e7f2887f9adbb1ad16e110545ef3bc57f9de2314a5c8388f723b8907be0f3ac90c6259bbe885ecc17645df3db7d488f805fa08' :: bytea
  , '\xf81fb54a825fced95eb033afcd64314075abfb0abd20a970892503436f34b863' :: bytea
  ) = false;

-- BAD SIGNATURE
SELECT ed25519.verify
  ( '\x4284abc51bb67235' :: bytea
  , '\x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000' :: bytea
  , '\xf81fb54a825fced95eb033afcd64314075abfb0abd20a970892503436f34b863' :: bytea
  ) = false;

-- BAD SIGNATURE: BAD PUBLIC KEY
SELECT ed25519.verify
  ( '\x4284abc51bb67235' :: bytea
  , '\xd6addec5afb0528ac17bb178d3e7f2887f9adbb1ad16e110545ef3bc57f9de2314a5c8388f723b8907be0f3ac90c6259bbe885ecc17645df3db7d488f805fa08' :: bytea
  , '\x0000000000000000000000000000000000000000000000000000000000000000' :: bytea
  ) = false;

-- EXPECTED SIGNATURE
SELECT ed25519.sign
  ( '\x4284abc51bb67235' :: bytea
  , '\xf81fb54a825fced95eb033afcd64314075abfb0abd20a970892503436f34b863' :: bytea
  , '\x3b26516fb3dc88eb181b9ed73f0bcd52bcd6b4c788e4bcaf46057fd078bee073' :: bytea
  ) = '\xd6addec5afb0528ac17bb178d3e7f2887f9adbb1ad16e110545ef3bc57f9de2314a5c8388f723b8907be0f3ac90c6259bbe885ecc17645df3db7d488f805fa08' :: bytea;
```
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] ~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] ~Tested execution of all binary files (usually in `./result/bin/`)~
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89478
base-commit: 3327b9a385f5ec2e219bf93b48896772b3f66afc
