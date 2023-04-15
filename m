From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.duckdb-engine: 0.6.9 -> 0.7.0
Date: Sat, 15 Apr 2023 17:28:13 +0000
Message-ID: <226252.r1386565420@nixpkgs.nixlore.dev>
In-Reply-To: <226252@nixpkgs.nixlore.dev>
References: <226252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226252#pullrequestreview-1386565420
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/Mause/duckdb_engine/issues/388 was support for SQLAlchemy > 2.0 added but the constraint was not updated. Would require that it's done in the `postPatch` section.
```bash
[...]
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./duckdb_engine-0.6.9-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement sqlalchemy<2.0.0,>=1.3.19 (from duckdb-engine) (from versions: none)
       > ERROR: No matching distribution found for sqlalchemy<2.0.0,>=1.3.19
```
