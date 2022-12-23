From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Fri, 23 Dec 2022 12:02:32 +0000
Message-ID: <158968.r1228893308@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#pullrequestreview-1228893308
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't have very strong opinions on this, although I feel like the intended use case overlaps with the reason https://github.com/NixOS/nixpkgs/pull/119942 was introduced.

---------------

I do have comments on implementation though: the `makeOverridable` calls should be added to `pkgs/build-support/foo` rather than `all-packages.nix`. This has two advantages:
- we get to keep `fetchFoo.override` (which is different from the added `(fetchFoo { ... }).override`)
- putting less logic in `all-packages.nix` is always good

For example, `fetchgithub/default.nix` would look like this:
```nix
{ lib, fetchgit, fetchzip }:

lib.makeOverridable (
/* rest of the file */
)
```
