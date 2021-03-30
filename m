From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.17 -> 1.20
Date: Tue, 30 Mar 2021 05:09:31 +0000
Message-ID: <116588.rc603785500@nixpkgs.nixlore.dev>
In-Reply-To: <116588.rc596474566@nixpkgs.nixlore.dev>
References: <116588@nixpkgs.nixlore.dev> <116588.rc596474566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116588#discussion_r603785500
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

bump. I just poked upstream about the reverted patch and a way forward with them, as no-one else (the original debian dev or someone else) seemed to bother on their ML.

I still don't want to include an extra revert patch as part of this PR, the vendoring is not new with the update and I could just remove this line and pretend this discussion never happened...
Sorry for the attitude but I dislike perfectionism in reviews; I'd do this for a new package and I could easily be talked into doing it in a separate PR (even if just waiting for next update would probably get it for "free"), but this PR is still an improvement in itself in my opinion.
