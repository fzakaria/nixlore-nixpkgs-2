From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] makeDBusConf: reduce build closure
Date: Sat, 18 Jun 2022 09:23:30 +0000
Message-ID: <178124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178124
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

\*buildInputs take .dev outputs by default, but we don't need it here.
The extra dependency (introduced by commit d1720612814) was breaking
tests like nixosTests.containers-imperative and nixosTests.installer.*
https://hydra.nixos.org/eval/1767666#tabs-still-fail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178124
base-commit: 5ee88ab21d1d16d22b768c7b40d3b7741caeff8d
