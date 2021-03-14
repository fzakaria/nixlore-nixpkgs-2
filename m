From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit cannot handle some tags that look like hashes anymore
Date: Sun, 14 Mar 2021 12:18:15 +0000
Message-ID: <116307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116307
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #104714 merged `nix-prefetch-git` cannot fetch all tags anymore: https://github.com/NixOS/nixpkgs/issues/114439#issuecomment-798801869

This isn't the fault of #104714 (only modifies `checkout_hash()`) but now it's a problem that `checkout_ref()` cannot fetch some tags.

In the case of #114439: `checkout_ref()` will be called with `hash=20210208` and `ref=`. and `ref_from_hash 20210208` will not return a reference.

Relevant code parts:

https://github.com/NixOS/nixpkgs/blob/6779902b32a208f39ab5d073714a12a7ac72bcf1/pkgs/build-support/fetchgit/nix-prefetch-git#L230-L235

https://github.com/NixOS/nixpkgs/blob/6779902b32a208f39ab5d073714a12a7ac72bcf1/pkgs/build-support/fetchgit/nix-prefetch-git#L167-L191

https://github.com/NixOS/nixpkgs/blob/6779902b32a208f39ab5d073714a12a7ac72bcf1/pkgs/build-support/fetchgit/nix-prefetch-git#L113-L117

Possible solutions:
- Merge `checkout_hash()` and `checkout_ref()`
  - Likely the most difficult solution and there might be a reason why we need both (haven't looked at that yet)
  - But IMO this might be the best solution as Git should also detect any ambiguities (e.g. if a tag and branch with the same name exist).
- Fix `ref_from_hash()`
  - The sed magic is too much for me (`\,$hash\t, { s,\(.*\)\t\(.*\),\2,; p; q}`) but `git ls-remote origin` could certainly correctly return the desired tag
 - Extend `checkout_hash()` to handle `"$object_type" == "tag" as well
   - Should be the easiest solution but it would be a dirty hack and we should IMO avoid it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116307
