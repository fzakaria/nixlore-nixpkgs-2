From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mkgmap:_4565_=E2=86=92_4600?=
Date: Sat, 30 Jan 2021 10:03:27 +0000
Message-ID: <111182.rc567226284@nixpkgs.nixlore.dev>
In-Reply-To: <111182.rc567088320@nixpkgs.nixlore.dev>
References: <111182@nixpkgs.nixlore.dev> <111182.rc567088320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111182#discussion_r567226284
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/default.nix b/pkgs/applications/misc/mkgmap/default.nix
> @@ -9,34 +9,27 @@
> [...]
> -  inherit version;
> +  version = "4600";
>  
> -  src = fetchsvn {
> -    inherit sha256;
> -    url = "https://svn.mkgmap.org.uk/mkgmap/mkgmap/trunk";
> -    rev = version;
> +  src = fetchurl {

With fetchurl you do not need to manually uncompress as well.
What I see is:

> ... This is primarily useful for dynamically generated archives, such as GitHub's /archive URLs, where **the unpacked  content of the zip file doesn't change, but the zip file itself may** (e.g. due to minor changes in the compression algorithm, or changes in timestamps).

So fetchzip is kind of workaround for some cases, where fetchurl doesn't work properly due to mentioned above reasons.
