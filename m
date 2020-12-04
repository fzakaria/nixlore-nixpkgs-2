From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: update to add support for LUKS2
Date: Fri, 04 Dec 2020 18:04:53 +0000
Message-ID: <100552.rc536281345@nixpkgs.nixlore.dev>
In-Reply-To: <100552.rc531722314@nixpkgs.nixlore.dev>
References: <100552@nixpkgs.nixlore.dev> <100552.rc531722314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100552#discussion_r536281345
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_mount/default.nix b/pkgs/os-specific/linux/pam_mount/default.nix
> @@ -1,11 +1,12 @@
> [...]
> +  name = "pam_mount-2.16-g40b6f2f";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/pam-mount/pam_mount/2.16/${name}.tar.xz";
> -    sha256 = "1rvi4irb7ylsbhvx1cr6islm2xxw1a4b19q6z4a9864ndkm0f0mf";
> +  src = fetchgit {
> +    url    = "git://git.code.sf.net/p/pam-mount/pam-mount";
> +    rev    = "40b6f2f920922ff8bbfb45d1d5dfd5a554c16f62";

At the time when I did this, there were not. Since then, it looks like upstream released 2.17, which includes this fix. I'll make a new PR to update to that instead.
