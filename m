From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guideline for adding patches
Date: Tue, 27 Jun 2023 14:24:00 +0000
Message-ID: <240141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240141
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

              I would like to either not mention how patches should be fetched, or explain the nuances of when to use `fetchpatch` vs `fetchurl`, because I see a lot of misunderstanding about it.  (Maybe this would make more sense elsewhere in the manual, and we could link to it here.)

`fetchpatch` for when a patch is generated in response to the request for it — .patch URLs provided by GitHub, for example.  It normalises the patches so that it (hopefully) won't have a different hash the next time it's fetched, which is good, but that comes at the consequence of complexity.  One of the main downsides to `fetchpatch` is that it depends on a specific, old version of patchutils to do this normalization, and because we can't ever change that, we now have `fetchpatch2`, which uses a newer version.  Additionally, some packages that are early enough in the bootstrap chain can't use `fetchpatch`, because they are dependencies of patchutils.

So for patches that are static files (e.g. patches checked into another distro's git repo, or raw messages from a mailing list archive), it's preferable to use `fetchurl` so we aren't adding even more dependencies on the behaviour of a specific version of patchutils when we don't need to.

_Originally posted by @alyssais in https://github.com/NixOS/nixpkgs/pull/240136#discussion_r1243816121_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240141
