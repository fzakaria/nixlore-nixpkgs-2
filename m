From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 19:23:00 +0000
Message-ID: <181723.rc934842796@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913728@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r934842796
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

Your approach looks good, seems to work because of how CMake's `execute_process` just doesn't throw an error unconditionally since Git doesn't exist.

Do you mind if it's pulled into this PR? I think that would be the best way to do this.
