From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.50.0 -> 0.51.2
Date: Tue, 20 Sep 2022 08:48:38 +0000
Message-ID: <191958.rc975065905@nixpkgs.nixlore.dev>
In-Reply-To: <191958.rc974704950@nixpkgs.nixlore.dev>
References: <191958@nixpkgs.nixlore.dev> <191958.rc974704950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191958#discussion_r975065905
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -32,8 +32,8 @@ stdenv.mkDerivation (rec {
>        googletest = fetchFromGitHub {
>          owner = "google";
>          repo = "googletest";
> -        rev = "release-1.10.0";
> -        sha256 = "1zbmab9295scgg4z2vclgfgjchfjailjnvzc6f5x9jvlsdi3dpwz";
> +        rev = "release-1.11.0";

You can use the hardcoded version, but then add a comment to point to source of package version. (As you just told me.)
Also, as the package has inner dependencies, it will require an update script to be upgrade-able by bot. So, it is desirable to test a general package because of this. I understand you have made an attempt, but if it is possible to package package in isolation, it makes the upgrade process easier (no need for special upgrade script).
