From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Thu, 25 Mar 2021 23:19:02 +0000
Message-ID: <117591.rc601899137@nixpkgs.nixlore.dev>
In-Reply-To: <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r601899137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    substituteInPlace libc/include/sys/cdefs.h --replace \
> +      "__has_builtin(__builtin_umul_overflow)" "1"
> +    substituteInPlace libc/include/bits/ioctl.h --replace \
> +      "!defined(BIONIC_IOCTL_NO_SIGNEDNESS_OVERLOAD)" "0"
> +  '';
> +  installPhase= ''
> +    # copy the bionic headers
> +    echo copying libc files

The comment and echo say different things.
