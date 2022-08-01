From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 18:56:49 +0000
Message-ID: <181723.rc934824256@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913728@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r934824256
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    owner = "mhx";
> +    repo = "dwarfs";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-bGJkgcq8JxueRTX08QpJv1A0O5wXbiIgUY7BrY0Ln/M=";
> +  };
> +
> +  # Needs tagged git repo for generating some files

> That would be to remove https://github.com/mhx/dwarfs/blob/main/cmake/version.cmake#L22-L30 and set the variables via ``-D <var>=<value>``. That won't be a mess, so please go that route.

There's also [these lines](https://github.com/mhx/dwarfs/blob/2a2d089cea3a711e2e7854adcb6dda702c3ba5fd/cmake/version.cmake#L44-51) that would need to be removed.

Also, after discussing this with others, I think that patching is better than Git repo initialization + committing because it's pretty easily removed. My apologies for flip-flopping on this.
