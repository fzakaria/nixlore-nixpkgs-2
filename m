From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: `overridePythonAttrs` should support `final: prev:` style overrides
Date: Sat, 30 Sep 2023 17:56:45 +0000
Message-ID: <258246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258246
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #119942, `mkDerivation` supports recursive definition of package attributes with
```nix
foo = mkDerivation (final: { });
foo_v2 = foo.overrideAttrs (final: prev: { });

# instead of
foo = mkDerivation rec { };
foo_v2 = foo.overrideAttrs (prev: { });
```

The `buildPythonPackage.overridePythonAttrs` functionality originally introduced in #26155 should also support this style of overrides (to avoid the `rec` antipattern and make the overrides more composable).

```nix
pyfoo = buildPythonPackage (final: { });
pyfoo_v2 = pyfoo.overridePythonAttrs (final: prev: { });

# instead of
pyfoo = buildPythonPackage rec { };
pyfoo_v2 = pyfoo.overridePythonAttrs (prev: { });
```

Also, this probably belongs in #1819.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258246
