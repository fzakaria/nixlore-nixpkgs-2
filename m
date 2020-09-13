From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: Fix 404 error by using git instead
Date: Sun, 13 Sep 2020 10:01:02 +0000
Message-ID: <97894.rc487508652@nixpkgs.nixlore.dev>
In-Reply-To: <97894.patch.a9597f957371@nixpkgs.nixlore.dev>
References: <97894@nixpkgs.nixlore.dev> <97894.patch.a9597f957371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97894#discussion_r487508652
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -32,12 +32,16 @@ let
> [...]
> -    sha256 = "03m4rvs2pd0hj0mdkdm3r4m1gh0bgwr0cvnqds297xnkfi5s01nx";
> +  # The debian version lacks behind the upstream version and also contains
> +  # a debian-specific suffix. We only fetch the debian repository to get the
> +  # default.script
> +  debianVersion = "1.30.1-6";
> +  debianSource = fetchgit {
> +    url = "https://salsa.debian.org/installer-team/busybox.git";
> +    rev = "debian/1%${debianVersion}";

Using fetchFromGitLab is preferred. (I did not touch the hash, it probably needs to be updated too).

```suggestion
  debianSource = fetchFromGitLab {
    domain = "salsa.debian.org";
    owner = "installer-team";
    repo = pname;
    rev = "debian/1%${debianVersion}";
```
