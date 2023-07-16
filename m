From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guideline for adding patches
Date: Sun, 16 Jul 2023 23:31:53 +0000
Message-ID: <240141.c1637216308@nixpkgs.nixlore.dev>
In-Reply-To: <240141@nixpkgs.nixlore.dev>
References: <240141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240141#issuecomment-1637216308
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When does `fetchurl` to a GitHub .patch file change its hash (and why does it happen)? I saw a PR using fetchurl with a GitHub .patch URL and realized I didn't know why it was important to pick one over the other for this case.

Those `.patch` URLs are generated on-the-fly, including not only the textual contents of the patch, "metadata" too (namely, a header with its creators' info and a description).

If the description of this patch changes, the hash will change too; however, the textual contents of patch, which really matter, didn't change at all.
