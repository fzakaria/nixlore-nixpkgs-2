From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Have a version of `toYAML` that outputs pretty YAML.
Date: Sun, 26 Dec 2021 18:09:08 +0000
Message-ID: <152262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152262
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`generators.toYAML` currently just outputs JSON:
https://github.com/NixOS/nixpkgs/blob/59b2ed7599c77be71f1d5a1bd05258c35aa28e89/lib/generators.nix#L198

While this is technically valid, it makes for some very hard to read config files.
To fix this, I've been copy-pasting this little package around:

`to-yaml-file.nix`
```
{ stdenv, writeText, haskellPackages }:
name:
config:
stdenv.mkDerivation {
  name = name;
  buildInputs = [ haskellPackages.json2yaml ];
  src = "${writeText "${name}.yaml" (builtins.toJSON config)}";
  buildCommand = ''
    json2yaml $src > $out
  '';
}
```

Is there any interest to upstream this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152262
