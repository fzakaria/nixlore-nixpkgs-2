From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `generators.toPlist` doesn't do XML encoding
Date: Mon, 03 May 2021 07:15:32 +0000
Message-ID: <121571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121571
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `generators.toPlist` function generates an XML document but does not seem to encode reserved XML characters, which can cause the generated document to be malformed. See https://github.com/nix-community/home-manager/issues/1976 for real-world example.

My proposed solution is to do something like
```
escapeXml = replaceStrings ["\"" "'" "<" ">" "&"] ["&quot;" "&apos;" "&lt;" "&gt;" "&amp;"];
…
str = ind: x: literal ind "<string>${escapeXml x}</string>
key = ind: x: literal ind "<key>${escapeXml x}</key>";
```
CC @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121571
