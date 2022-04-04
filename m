From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: init at 3.1.10
Date: Mon, 04 Apr 2022 13:33:44 +0000
Message-ID: <167103.rc841743163@nixpkgs.nixlore.dev>
In-Reply-To: <167103.rc841527272@nixpkgs.nixlore.dev>
References: <167103@nixpkgs.nixlore.dev> <167103.rc841527272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167103#discussion_r841743163
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xfsdump/default.nix b/pkgs/tools/filesystems/xfsdump/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchgit {
> +    url = "git://git.kernel.org/pub/scm/fs/xfs/xfsdump-dev.git";
> +    rev = "3607469d0a8ca3513bfb6093a0da9932dddc8979";
> +    sha256 = "sha256-rvclxQUJ80J0+RuwjyK3LyTvSZnDmzvmgboAPFsXFYM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoconf automake gettext libtool

I was thinking of: `mirror://kernel/linux/utils/fs/xfs/${pname}/${pname}-${version}.tar.xz` for the tarball.

If `autoreconfHook` doesn't work then just stick with what's there rn :shrug:
