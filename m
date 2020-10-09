From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] heaptrack: build with zstd support
Date: Fri, 09 Oct 2020 17:59:30 +0000
Message-ID: <100096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100096
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Heaptrack](https://github.com/KDE/heaptrack) has supported `zstd` since around https://github.com/KDE/heaptrack/commit/4edc10044f2743e067b0387d04518b94afd602e1.
The AppImage has been built with support for `zstd` since around https://github.com/KDE/heaptrack/commit/dd6a4e83ca6b0a7016e60df0ce4201c429ff266b.

Supporting `zstd` allows for e.g. opening `heaptrack.$APP.$PID.zst` files.

I am happy to make this an option that is initially disabled if it's not something we want to enable by default.

###### Things done
- Add `zstd` to `buildInputs`

###### Results
After building with `zstd` in `buildInputs`, I am able to open `heaptrack.*.zst` files and navigate them with the `heaptrack`.

The increase in closure size seems negligible:
```
nix path-info -Ss
/nix/store/1xai6fj16i9iwishi5a0vxxwh9mc90xx-heaptrack-1.2.0         1819808      1490725304
/nix/store/2n9a4s18ai89g6f5c69dcj0fr44x4whc-heaptrack-1.2.0         1916016      1491624872

nix path-info -Ssh
/nix/store/1xai6fj16i9iwishi5a0vxxwh9mc90xx-heaptrack-1.2.0        1.7M    1.4G
/nix/store/2n9a4s18ai89g6f5c69dcj0fr44x4whc-heaptrack-1.2.0        1.8M    1.4G
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100096
base-commit: 0da82de388a5214522262a3885080bad1c02fd1b
