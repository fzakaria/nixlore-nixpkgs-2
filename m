From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] Fix wrapper arguments escaping
Date: Fri, 06 May 2022 16:43:42 +0000
Message-ID: <171836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171836
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages invoke `makeWrapper` like this:

```
wrapProgram foo --prefix PATH : ${bins}
```

The lack of escaping is a problem in cases where `bins` might be an empty string. The problem is becoming more apparent with https://github.com/NixOS/nixpkgs/pull/164163 merged, because `makeWrapper` used to silently do nothing if the third argument to `--prefix` is missing, while `makeBinaryWrapper` fails.

This PR fixes all instances of this pattern I could find where `bins` has a chance of being empty (hence leaving alone statically okay cases like `--prefix PATH : ${lib.makeBinPath [ hello ]}`).

ZHF https://github.com/NixOS/nixpkgs/issues/172160

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171836
base-commit: d89d7af1ba23bd8a5341d00bdd862e8e9a808f56
