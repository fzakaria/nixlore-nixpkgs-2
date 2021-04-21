From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] Mark Chromium as insecure?
Date: Wed, 21 Apr 2021 13:18:50 +0000
Message-ID: <120059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120059
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting Chromium M90 has been unsuccessful so far (#119551) and yesterday a new version was released (#120056) with CVE-2021-21224 (High, Type Confusion in V8) for which Google is aware that exploits exist in the wild and that affects the Chromium version of NixOS 20.09 as well (according to this source at least: https://www.cybersecurity-help.cz/vulnerabilities/52371/).

I lack both time and motivation to make the backport work (https://github.com/NixOS/nixpkgs/pull/119551#issuecomment-821089843 [0]) so therefore I propose marking `chromium` on NixOS 20.09 as insecure (which really isn't ideal but better than pretending everything's fine / ignoring it).

[0]: If someone wants to take a look that is obviously welcome but it's likely not that easy (if `-latomic` is also added on `nixos-unstable` we might be missing a GCC/stdenv change; there are also other workarounds that might work).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120059
