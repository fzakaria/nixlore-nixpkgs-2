From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reduce closure size of mkShell
Date: Wed, 10 Feb 2021 09:08:28 +0000
Message-ID: <112633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112633
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently in a place with low bandwidth internet and am experimenting with nix inside containers.
I noticed that every mkShell, even with empty buildInputs, pulls in a lot of dependencies which aren't really needed.
gcc for example is always present and bloats up the closure size.
Currently the minimum closure size of mkShell seems to be around 60 MB.

Would a PR be welcomed that reduces the default dependencies, by for example basing mkShell off of stdenvNoCC?

**Notify maintainers**

@zimbatm

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - mkShell
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112633
