From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicktype: use buildNpmPackage
Date: Tue, 12 Sep 2023 10:26:02 +0000
Message-ID: <254443.rc1322829660@nixpkgs.nixlore.dev>
In-Reply-To: <254443.patch.a4701fcf3e9c@nixpkgs.nixlore.dev>
References: <254443@nixpkgs.nixlore.dev> <254443.patch.a4701fcf3e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254443#discussion_r1322829660
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quicktype/package.nix b/pkgs/by-name/qu/quicktype/package.nix

`pkgs/by-name` will define the package as a top-level package, whereas before it was under `nodePackages[_latest].quicktype`. This should only be done if the package doesn't provide a supported library component which should be usable from different nodejs versions.

It looks like quicktype [is supported as a library](https://github.com/quicktype/quicktype#calling-quicktype-from-javascript), so I don't think `pkgs/by-name` should be used, because it would lead to quicktype not working as a library for non-default nodejs versions, unless the nodejs version is overridden.

See also [`pkgs/by-name` limitations](https://github.com/NixOS/nixpkgs/blob/225886d81ae1b0195b5c2f6a249535da779b9681/pkgs/by-name/README.md#limitations)
