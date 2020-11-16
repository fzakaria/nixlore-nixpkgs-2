From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Mon, 16 Nov 2020 21:29:10 +0000
Message-ID: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there isn't a tracking issue about this long-term effort yet (e.g. to mention in commit messages and to make it sprintable).

Nixpkgs moved to an explicit versioning scheme, with the plan to change all packages like so:

```diff
-name = "mypackage-1.2.3";
+pname = "mypackage";
+version = "1.2.3";
```

**See the sprint checkbox list for the remaining packages: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-728752185**

This obviates `meta.version` and `meta.tag`; they should be removed (as discussed in #12156).

Tangentially related: Where to put `unstable` versions / package names (see #68518).

### Details on what's right and what isn't

Note that the following pattern is not good because it still uses `name`:

```
let
  pname = "mypackage";
  version = "1.2.3";
in
  mkDerivation {
    name = "${pname}-${version}";
  }
```

In the new approach, `pname` and `version` have to be given directly to `mkDerivation`.

You can use `mkDerivation rec` to be able to re-use e.g. `version` in `src` or other fields:

```
mkDerivation rec {
  pname = "mypackage";
  version = "1.2.3";

  src = {
    ... expression using `version` variable here ...
  };
}
```

## Automation

You can link big treewide efforts/PRs here (tick merged ones):

* [x] #67513
* [x] #66751
* [x] #66585

## Tasks

* [ ] Move all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
  * See https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-728752185 for the sprint checkbox list remaining packages
* [x] Somebody confirm that `meta.tag` should indeed be removed as well
* [x] Remove [`update-walker.sh`](https://github.com/NixOS/nixpkgs/blob/dd9d37aac56eb1fe6db10bee57ba7372da540ce2/pkgs/build-support/upstream-updater/update-walker.sh) script? Ask @7c6f434c: #151363
* [x] Remove nixpkgs manual entry about `updateWalker` because it's the last reference to `update-walker.sh`: #151363

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103997
