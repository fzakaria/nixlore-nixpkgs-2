From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] imgbrd-grabber: init at 7.3.2
Date: Mon, 19 Oct 2020 03:27:27 +0000
Message-ID: <101048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101048
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[imgbrd-grabber](https://github.com/Bionus/imgbrd-grabber): "Very customizable imageboard/booru downloader with powerful filenaming features."
#### Closes #67632
Can be sourced by [Hydrus](https://github.com/hydrusnetwork/hydrus) once #101034 is merged.

###### Things Done
I only considered the Linux application but I doubt it would be much work to get things working on macOS.

###### Notes
~I initially tried to build from source, but the build uses `npm install` for [sites module](https://github.com/Bionus/imgbrd-grabber/tree/d21116ba83096d37cbe7d3b7d620dd7e10d73cfc/src/sites).~
~Additionally, the `package.json <https://github.com/Bionus/imgbrd-grabber/blob/d21116ba83096d37cbe7d3b7d620dd7e10d73cfc/src/sites/package.json>` does not contain a `version` (required for [node2nix](https://github.com/svanderburg/node2nix)), so I settled on packaging the binary application for now.~
#### Update:
I have pushed an expression that builds the application from source.

___

#### Bugs
With `7.3.2`, `Grabber-cli` crashes when used.
This is solved by https://github.com/Bionus/imgbrd-grabber/commit/3814631c0c332970330475450d64fc3de70c7e81.
This has not yet been merged, and the patch does not apply cleanly on top of `7.3.2`.
For more information, see the [issue](https://github.com/Bionus/imgbrd-grabber/issues/2094).

___
cc @klorophatu @toyo-chi @hyarsan @deliciouslytyped

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101048
base-commit: ad3234b7d68d65e5d1ccfc6ddfb4cea267441255
