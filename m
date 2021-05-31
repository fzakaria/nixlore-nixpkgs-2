From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btrfs-progs: build from source, not release tarball
Date: Mon, 31 May 2021 08:43:15 +0000
Message-ID: <124974.rc642320737@nixpkgs.nixlore.dev>
In-Reply-To: <124974.rc642104387@nixpkgs.nixlore.dev>
References: <124974@nixpkgs.nixlore.dev> <124974.rc642104387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124974#discussion_r642320737
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -1,29 +1,57 @@
> [...]
>  
> -  # gcc bug with -O1 on ARM with gcc 4.8
> -  # This should be fine on all platforms so apply universally
> -  postPatch = "sed -i s/-O1/-O2/ configure";
> +  preConfigure = ''
> +    patchShebangs autogen.sh
> +    sh autogen.sh
> +  '';

auroreconfHook doesn't work because `autoconf --force` returns this:

```
configure.ac:7: error: possibly undefined macro: AC_DEFINE
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure.ac:246: error: possibly undefined macro: AC_MSG_WARN
```

Running autogen.sh is the only way to get the source to configure AFAICT.
