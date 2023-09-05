From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make formats work with `buildDocsInSandbox`
Date: Tue, 05 Sep 2023 10:03:30 +0000
Message-ID: <253402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253402
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

              > Would it be possible to move (at least) `formats.libconfig.type` outside `pkgs`? Otherwise modules depending on this type must use `meta.buildDocsInSandbox = false`.

This is a broader issue that applies to all formats. I'd like to have a module argument called `formats` that is `pkgs.formats` but partly stubbed out when building docs. I don't think it has to be completely separate, and separating it would remove the benefit of configuring both the type and the generator simultaneously (where that's relevant - not JSON for instance, but iirc for INI it matters). It's nice for them to be guaranteed to be in sync.

_Originally posted in https://github.com/NixOS/nixpkgs/issues/246115#issuecomment-1705357148_

cc @infinisil wdyt?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253402
