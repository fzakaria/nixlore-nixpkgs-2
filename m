From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] microsoft-edge: Rewrite update script to use latest version
Date: Fri, 03 Mar 2023 19:51:21 +0000
Message-ID: <219395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

When there are multiple versions for the same package in the Packages file, our old update script may not work as expected. This PR fixes it by rewriting the old update script using Python.

For example, the current Packages file looks like
```
1  │ Package: microsoft-edge-stable
2  │ Version: 108.0.1462.54-1
.. | ...
18 │ Package: microsoft-edge-stable
19 │ Version: 109.0.1518.49-1
.. | ...
```

Our update script will use version `108.0.1462.54` and ignore others, but it's not actually the latest.

TODO: maybe consider adding `passthru.updateScript`, but I don't know how to do it.

###### Things done

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219395
base-commit: f33e940096a131b38e27837e589f1962557e8f82
