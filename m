From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crystal builder supports only github and cannot handle pre-releases
Date: Fri, 25 Mar 2022 09:23:46 +0000
Message-ID: <165748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165748
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We call only `fetchFromGitHub` in our crystal builder, which means other sources aren't supported.

If a shard is tagged on GH as a pre-release, it isn't downloadable using `fetchFromGitHub` without munging the `rev` attribute as the URL is different.

Example: `rev = "v0.6.4";` vs `rev = "refs/tags/v0.6.4";` for crystal-email ref https://github.com/arcage/crystal-email/issues/74

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165748
