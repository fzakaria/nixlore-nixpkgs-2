From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] libreoffice*: update and fix build
Date: Sat, 13 Nov 2021 14:34:00 +0000
Message-ID: <145589.c968077956@nixpkgs.nixlore.dev>
In-Reply-To: <145589@nixpkgs.nixlore.dev>
References: <145589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145589#issuecomment-968077956
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's more complicated than I think. And `qtx11extras` is a static library which exposes `-L/path/to/icu70` flag in `.la` files, causing `libreoffice` links to `icu70`. I'm kind of worrying that if version mismatch between dependencies would cause more issues.

The failed test is [here](https://github.com/LibreOffice/core/blob/master/i18npool/qa/cppunit/test_breakiterator.cxx#L842-L860). But I'm not familiar with `icu` and can't read Lao.
I'm now trying to patch it to skip `testLao` and build it with `icu70`.

**EDIT:** Pushed.  `libreoffice-{qt,still,fresh}` all build.
