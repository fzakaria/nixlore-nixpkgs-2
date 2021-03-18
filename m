From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.17 -> 1.20
Date: Thu, 18 Mar 2021 00:52:57 +0000
Message-ID: <116588.rc596479398@nixpkgs.nixlore.dev>
In-Reply-To: <116588.rc596474566@nixpkgs.nixlore.dev>
References: <116588@nixpkgs.nixlore.dev> <116588.rc596474566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116588#discussion_r596479398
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

current 1.17 already vendors it, it's just not explicit here -- I don't mind doing it but it should be unrelated to this PR: just making it clear we're vendoring it is an improvement over vendoring it without a word already.

As things stand there is work from debian to devendor libbpf, upsteam merged a patch for it during 1.20 development cycle but it got reverted at the last minute. I'm confident enough 1.21 will be easier to devendor -- see https://www.spinics.net/lists/dwarves/msg00732.html
Well, doing it now would mean reverting https://git.kernel.org/pub/scm/devel/pahole/pahole.git/commit/?id=7943374ac574b94b00c1c1d30fd106bdf2230140 back again ourselves and probably wouldn't be too bad, but I still think it's unrelated
