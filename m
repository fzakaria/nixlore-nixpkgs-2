From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.6.0?=
Date: Tue, 20 Jun 2023 09:23:44 +0000
Message-ID: <238422.rc1234992348@nixpkgs.nixlore.dev>
In-Reply-To: <238422.rc1233324525@nixpkgs.nixlore.dev>
References: <238422@nixpkgs.nixlore.dev> <238422.rc1233324525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238422#discussion_r1234992348
X-GitHub-Login: SuperSandro2000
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

> What does this mean & what is the problem?

the conditional should be removed if possible because when updating it might be forgotten and makes the patch situation in general more complex
