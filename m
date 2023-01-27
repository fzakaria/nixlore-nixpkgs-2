From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 27 Jan 2023 14:33:12 +0000
Message-ID: <212795.rc1089029107@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1088913528@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1088913528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1089029107
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh b/pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh
> @@ -0,0 +1,27 @@
> [...]
> +    # building setuptools-rust. It is the same version as the one we use to
> +    # build setuptools-rust for but possibly for a different target platform.
> +    # The easiest way is to use Python as provided in the package that uses this
> +    # hook.
> +    local pypath
> +    pypath="$(command -v python)"
> +    pypath="${pypath%/bin/python}"
> +    export PYO3_CROSS_LIB_DIR="$pypath/lib/@pyLibPrefix@"

Unfortunately not.  The `setuptools-rust` package is being build for build platform (host is build) with target to cross platform. The `pythonForBuild` gives me python for build. I need python for target platform.
