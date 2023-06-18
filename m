From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.6.0?=
Date: Sun, 18 Jun 2023 17:03:56 +0000
Message-ID: <238422.rc1233340287@nixpkgs.nixlore.dev>
In-Reply-To: <238422.rc1233324525@nixpkgs.nixlore.dev>
References: <238422@nixpkgs.nixlore.dev> <238422.rc1233324525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238422#discussion_r1233340287
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -22,9 +23,17 @@ ocamlPackages.buildDunePackage {
> [...]
>      rev = version;
> -    sha256 = "sha256-M4gaPxBxQ1Bk2C3BwvobYHyaWKIZgQ6buZ6S5wBlvPg=";
> +    sha256 = "MblwVacfK9CfoO0TEND+bqdi7iQayBOJKKOhzE7oiVk=";
>    };
>  
> +  patches = lib.lists.optional
> +    (lib.strings.versionAtLeast ocamlPackages.camomile.version "2.0.0")
> +    (fetchpatch {

What does this mean & what is the problem? There was already a [long conversation](https://github.com/NixOS/nixpkgs/pull/225735) for the 4.5.0 merge request (not merged because...) because Camomile 2.0 is not stable enough for Nixpkgs. This patch, written by the maintainer, allows `soupault` to upgrade, while the OCaml community works to make Camomile more stable/backwards compatible. If/when a Camomile 2.x upgrade _is_ merged, we don’t want Soupault 4.6.0 to use the 1.x patch at all, but instead use the actual 2.x version.
