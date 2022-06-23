From: "monyarm" <monyarm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] importCargoLock: Fix build failure caused by duplicate dependency in Cargo.toml
Date: Thu, 23 Jun 2022 11:37:41 +0000
Message-ID: <178714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178714
X-GitHub-Login: monyarm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issue caused when a Cargo.toml contains the same dependency multiple times. In such a scenario the build would fail, since it couldn't link the file due to a permission issue.

###### Description of changes

```
if [ ! -L "$out/$(basename "$crate" | cut -c 34-)" ]; then
          ln -s "$crate" "$out/$(basename "$crate" | cut -c 34-)"
fi
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178714
base-commit: 6141b8932a5cf376fe18fcd368cecd9ad946cb68
