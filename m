From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: modules using type = pkgs.formats.<foo> have odd type descriptions
Date: Sun, 06 Nov 2022 15:59:03 +0000
Message-ID: <199863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199863
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Here, an example from `man configuration.nix`:
```
       services.adguardhome.settings
           [...]
           Type: YAML value

           Default: { }
```
Looking at `Type: YAML value` above, I'd expect to pass a string, but it really does take a Nix attrset (which then gets converted to YAML internally).

### Expected behavior
I guess I'd like for the type documentation to say it's a Nix value of some sort. Maybe `Nix value, internally converted to <type>`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199863
