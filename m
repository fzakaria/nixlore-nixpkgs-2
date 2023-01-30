From: "bhoudebert" <bhoudebert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using docker during a nix build
Date: Mon, 30 Jan 2023 08:42:12 +0000
Message-ID: <213526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213526
X-GitHub-Login: bhoudebert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

## Situation

We are building a Rust application which need to contact at build time a live instance of a postgres instance (sqlx crate), so let's say a docker container. We know this is quite an unorthodox thing and we do not wish to use any offline pattern.

We tried to move forward using `buildRustPackage`,but as expected, it does not work as is when it tries to connect to the database. We got either connection failure or cannot connect to docker (when we tried to start a docker container).

## Questions

- Is it possible to contact the host docker daemon via docker.sock?
- Is there any way to start a daemon during the `buildPhase`?

We are a bit short on how to solve that part and we really want to avoid at all cost using the `cargo sqlx prepare` (offline mode) as it does not totally enforce discrepancies between sql/schema.

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213526
