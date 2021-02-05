From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: *FlagsArray do not work as people expect them to
Date: Fri, 05 Feb 2021 17:26:29 +0000
Message-ID: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`buildGoModule` ignores `buildFlagsArray`

For example `nebula` is built without `-ldflags='-X main.Build=${version}'` despite the instruction
https://github.com/NixOS/nixpkgs/blob/bff1304ec286592736aafc9db3e4c449d57be76d/pkgs/tools/networking/nebula/default.nix#L20

**To Reproduce**
Steps to reproduce the behavior:
```
$(nix-build -E "with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/master.tar.gz) {}); nebula")/bin/nebula -version
$(nix-build -E "with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/release-20.09.tar.gz) {}); nebula")/bin/nebula -version
$(nix-build -E "with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/release-20.03.tar.gz) {}); nebula")/bin/nebula -version
```

**Expected behavior**
```
Version: 1.3.0
```

**Screenshots**
```
Version: 
```

**Notify maintainers**
@zowoq @flokli @c00w @kalbasit @marsam @basvandijk @Mic92 @Br1ght0ne

**Metadata**
reproducible with `release-20.03`, `release-20.09` and `master`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112054
