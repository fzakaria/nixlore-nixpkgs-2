From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Transparent import of json and toml files
Date: Sat, 13 May 2023 21:01:23 +0000
Message-ID: <231885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231885
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Is your feature request related to a problem? Please describe.**
This is not a problem, just a possible convenience.

**Describe the solution you'd like**
The builtin `import` function should support transparent imports of `.json` and `.toml` files based on the extension of the file.

**Describe alternatives you've considered**
```nix
let
  import = path:
    if lib.hasSuffix ".json" path
      then lib.importJSON path
    else if (lib.hasSuffix ".toml" path)
      then lib.importTOML path
    else import path ;
in import
```

**Additional context**
As a bonus, it could support the importing of directories as well via `default.json` and `default.toml` files.
If a `default.nix` file exists, it should take preference.

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231885
