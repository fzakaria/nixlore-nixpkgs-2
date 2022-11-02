From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Wed, 02 Nov 2022 12:46:34 +0000
Message-ID: <194232.c1300332895@nixpkgs.nixlore.dev>
In-Reply-To: <194232@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#issuecomment-1300332895
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yuck, looks like they force pushed in their piet repo so the rnote package no longer builds:

```
    Updating git repository `https://github.com/flxzt/piet`
error: failed to sync
Caused by:
  failed to load pkg lockfile
Caused by:
  failed to get `piet` as a dependency of package `rnote-compose v0.1.0 (/build/source/rnote-compose)`
Caused by:
  failed to load source for dependency `piet`
Caused by:
  Unable to update https://github.com/flxzt/piet?branch=rnote#de9a2b72
Caused by:
  object not found - no match for id (de9a2b7270424b9f49ac9fa81f0f1aa7387de4d5); class=Odb (9); code=NotFound (-3)
error: builder for '/nix/store/03wfr27kq5b0y4yrn64aaybp4ys3xrja-rnote-0.5.7-vendor.tar.gz.drv' failed with exit code 101;
       last 10 log lines:
       >   failed to get `piet` as a dependency of package `rnote-compose v0.1.0 (/build/source/rnote-compose)`
       >
       > Caused by:
       >   failed to load source for dependency `piet`
       >
       > Caused by:
       >   Unable to update https://github.com/flxzt/piet?branch=rnote#de9a2b72
       >
       > Caused by:
       >   object not found - no match for id (de9a2b7270424b9f49ac9fa81f0f1aa7387de4d5); class=Odb (9); code=NotFound (-3)
```

Switching to building from [main](https://github.com/flxzt/rnote/commit/393c84e40d9bad7c13933f9ac4ca94e4e004ec47) will probably be necessary.
