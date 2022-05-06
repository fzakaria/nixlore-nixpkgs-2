From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.pleroma: fix test, remove toot patch
Date: Fri, 06 May 2022 14:55:04 +0000
Message-ID: <171825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171825
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

96aaf29234d4dd39d3fcd49452039269f4730f4f reverted  e7f6370701a3e65082e67cd0f9696bcd32c2e9ec who was in charge of fixing the Pleroma NixOS VM test.

Re-applying the reverted fix.

-----------
nixosTests.pleroma: fix test, remove toot patch

It was originally impossible to login in toot without having an
interactive shell. I opened https://github.com/ihabunek/toot/pull/180
upstream to fix that and fetch this patch for this test.

The author decided to fix the issue using a slightly different
approach at https://github.com/ihabunek/toot/commit/a3eb5dca24e3efa8f16ebcdc4b7d635dc9af03b7

Because of this upstream fix, our custom patch does not apply anymore.
Using that stdin-based login upstream feature.

------------------------------------

Cc: @yu-re-ka 

@GrahamcOfBorg test pleroma

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171825
base-commit: 206cac7ebddaab7320c8ab0b2d20e50232b571db
