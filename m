From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Sat, 26 Mar 2022 23:16:43 +0000
Message-ID: <165781.r922366351@nixpkgs.nixlore.dev>
In-Reply-To: <165781@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#pullrequestreview-922366351
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Here's a diff with some changes:
- formatting
- fix version (this builds the latest commit not release 1.0.2)
- additionally packaging dedicated (headless & GUI) server variants
- Darwin support for server variants
- setting `meta.mainProgram` based on variant
- marking game broken on Darwin (actual game is missing audio-related code, a small patch fixed audio init but the actual game had severe problems) and aarch64 (there's an upstream issue about code compilation & audio init problems on aarch64-linux)

[dynablaster-revenge.diff.txt](https://github.com/NixOS/nixpkgs/files/8356494/dynablaster-revenge.diff.txt)

`preFixup` has a commented-out wrapper argument that makes use of a new wrapper function currently in staging (along with some treewide changes that moved existing wrappers to this new function, #164746). For testability reasons use `--cd "cd ..."`, but please switch to `--chdir "..."` before merging.

Haven't corrected it in the above diff but I think the licenses are wrong, where did you get them from? Looks more like `[ gpl2Plus cc-by-nc-40 ]` to me.
