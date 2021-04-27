From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movine: init at 0.11.0
Date: Tue, 27 Apr 2021 07:55:02 +0000
Message-ID: <120754.r645527376@nixpkgs.nixlore.dev>
In-Reply-To: <120754@nixpkgs.nixlore.dev>
References: <120754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120754#pullrequestreview-645527376
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Dont use `pkgs.<…>` in derivations, always explicitly specify what packages you need at the top.
- Darwin-specific frameworks are usually used by `inherit`ing them on the `callPackage` level & again specifying only their package names in the derivation.
- I think it's usually better to use the default package name `postgresql` in the derivation and set it to a specific version `postgresql_12` on the `callPackage` level. You can disagree and leave it as-is if you want, but be aware that overriding the `postgresql` version will look abit more awkward.
  `movine.override { postgresql_12 = postgresql_13; }`
  That aside, does `postgresql_12` need to be pinned to this version? If `postgresql` (`postgresql_11` currently) would work for this package as well then you should use that instead and `override` it locally to whatever version you'd prefer. If it wouldn't, maybe a comment to explain why that's the case would help.

Please also reorder the commits. First should be the commit that adds you to the maintainers list, second should be the package init.
