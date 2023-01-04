From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsStatic.protobufc: fix build
Date: Wed, 04 Jan 2023 22:58:55 +0000
Message-ID: <209107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209107
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream effectively puts "-lprotobuf -lprotoc" as linking flags, while in fact
"protoc.a" depends on "protobuf.a", so flags should be in reverse order.

It is simpler to append one more "-lprotobuf" than to make patch to fix order.
That means that linker will scan "protobuf.a" twice, but price is neglectable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209107
base-commit: 9fcedd1a59bc0d9cc31a4824a3496f51c71acd06
