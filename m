From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix segfaults on ppc64
Date: Sat, 31 Oct 2020 18:57:27 +0000
Message-ID: <101315.rc515527849@nixpkgs.nixlore.dev>
In-Reply-To: <101315.rc515526412@nixpkgs.nixlore.dev>
References: <101315@nixpkgs.nixlore.dev> <101315.rc515526412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101315#discussion_r515527849
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -113,6 +114,14 @@ stdenv.mkDerivation {
>      if version == "1.55.0"
>      then ./darwin-1.55-no-system-python.patch
>      else ./darwin-no-system-python.patch)
> +  # Fix boost-context segmentation faults on ppc64 due to ABI violation
> +  ++ optional (versionAtLeast version "1.61" &&
> +               versionOlder version "1.71") (fetchpatch {

That's what I had originally, but then I saw this rationale https://github.com/NixOS/nixpkgs/pull/100807#discussion_r508640789. Although I suppose there's no risk of this patch rotting since it only applies to older versions
