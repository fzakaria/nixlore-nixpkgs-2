From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.17 -> 1.20
Date: Wed, 31 Mar 2021 02:29:38 +0000
Message-ID: <116588.rc604551744@nixpkgs.nixlore.dev>
In-Reply-To: <116588.rc596474566@nixpkgs.nixlore.dev>
References: <116588@nixpkgs.nixlore.dev> <116588.rc596474566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116588#discussion_r604551744
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pahole/default.nix b/pkgs/development/tools/misc/pahole/default.nix
> @@ -2,11 +2,12 @@
> [...]
> -  version = "1.17";
> +  version = "1.20";
>    src = fetchgit {
>      url = "https://git.kernel.org/pub/scm/devel/pahole/pahole.git";
>      rev = "v${version}";
> -    sha256 = "13dxsmhpf9n2wqggf4gd6f12rm0vhv0q96jd50gkvaxzzvgpzzbc";
> +    sha256 = "11q9dpfi4qj2v8z0nlf8c0079mlv10ljhh0d1yr0j4ds3saacd15";
> +    fetchSubmodules = true;

Thanks, and sorry for the attitude.

In this case libbpf is a repeat offender (for example bcc also uses the `bcc-src-with-submodule` release tarball despite having had a way of using the system's libbpf since 0.12 (~Dec 2019)); so while I agree cleanups would be good I think it should be independent of simple updates and I'd rather work with upstream along the debian efforts first than duplicate work.
I'll work on this when time allows
