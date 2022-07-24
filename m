From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ithc: init at unstable-2022-06-07
Date: Sun, 24 Jul 2022 15:09:01 +0000
Message-ID: <181330.rc928272370@nixpkgs.nixlore.dev>
In-Reply-To: <181330.patch.7cfe5b129a8d@nixpkgs.nixlore.dev>
References: <181330@nixpkgs.nixlore.dev> <181330.patch.7cfe5b129a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181330#discussion_r928272370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ithc/default.nix b/pkgs/os-specific/linux/ithc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  makeFlags = kernel.makeFlags ++ [
> +    "VERSION=${version}"
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs .

We should only patch the files or directories which are necessary. Checking every file takes a bit of time.
