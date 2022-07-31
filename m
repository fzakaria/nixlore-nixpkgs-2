From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Sun, 31 Jul 2022 02:29:21 +0000
Message-ID: <181723.rc933915457@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913728@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r933915457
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

See https://github.com/mhx/dwarfs/blob/2a2d089cea3a711e2e7854adcb6dda702c3ba5fd/cmake/version.cmake, these could be manually generated pretty easily -- you'd also want to remove [this line](https://github.com/mhx/dwarfs/blob/2a2d089cea3a711e2e7854adcb6dda702c3ba5fd/CMakeLists.txt#L62) from the CMakeLists file, so Git can be removed from `nativeBuildInputs`. (The file unconditionally executes Git commands, else I'd recommend not patching it out at all since it checks to make sure the files exist before overriding them.)
