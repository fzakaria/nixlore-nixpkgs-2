From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] paperless-ngx: init at 1.6.0, update NixOS service
Date: Mon, 11 Apr 2022 15:57:01 +0000
Message-ID: <168288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168288
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Summary of this PR
- Add pkg `paperless-ngx`
- Remove pkg `paperless-ng` and add alias to `paperless-ngx`.
  `paperless-ngx` is backwards-compatible with `paperless-ng` and, so far, only contains minor improvements and bugfixes.
  There's no reason to keep `paperless-ng`, which won't be developed any further.
- Rename `services.paperless-ng` to `services.paperless` and use package `paperless-ngx`.
  This is fully backwards compatible and works seamlessly for existing users of `paperless-ng`.
  **Edit:** To [simplify the service](https://github.com/NixOS/nixpkgs/pull/168288#discussion_r848465902), I've introduced a [minor breaking change](https://github.com/NixOS/nixpkgs/blob/0977227b8622daccb5a8435d3d4216eedf845973/nixos/doc/manual/release-notes/rl-2205.section.md).

#### Things done

- [x] built `nixosTests.paperless` on `x86_64-linux`
- [x] manually tested the migration from an instance of `services.paperless-ng` to `services.paperless` (`paperless-ngx`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168288
base-commit: 592dc9ed7f049c565e9d7c04a4907e57ae17e2d9
