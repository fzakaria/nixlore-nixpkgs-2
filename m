From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ithc: init at unstable-2022-06-07
Date: Sun, 24 Jul 2022 16:27:48 +0000
Message-ID: <181330.rc928282275@nixpkgs.nixlore.dev>
In-Reply-To: <181330.rc928272370@nixpkgs.nixlore.dev>
References: <181330@nixpkgs.nixlore.dev> <181330.rc928272370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181330#discussion_r928282275
X-GitHub-Login: aacebedo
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

ok I removed the `patchSheBangs`
