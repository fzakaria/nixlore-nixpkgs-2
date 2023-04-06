From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dante: disable getaddrinfo() checks if cross
Date: Thu, 06 Apr 2023 02:34:05 +0000
Message-ID: <224929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224929
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR contains three changes to `dante` which would merge-conflict with each other if submitted separately.

The first commit fixes breakage resulting from a recent upgrade to autoconf:

- dante: include gnugrep and gawk in nativeBuildInputs if autoreconfHook-ing

The second commit runs `autoreconfHook` unconditionally, rather than only on one platform, so we notice problems more quickly:

- dante: autoreconfHook unconditionally

The third change expands the set of conditions under which we bypass dante's configure-time `getaddrinfo()` check to include not only mips native builds, but also all cross builds.  The bypass is required in both cases:

- dante: disable getaddrinfo() checks if cross

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224929
base-commit: d503b6e1938c6cc7646b33547da4da779ba104c5
