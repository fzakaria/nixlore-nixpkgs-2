From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker: 20.10.6 -> 20.10.7
Date: Mon, 14 Jun 2021 05:59:31 +0000
Message-ID: <125946.rc650666060@nixpkgs.nixlore.dev>
In-Reply-To: <125946.patch.e2b28504ab04@nixpkgs.nixlore.dev>
References: <125946@nixpkgs.nixlore.dev> <125946.patch.e2b28504ab04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125946#discussion_r650666060
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -75,6 +75,10 @@ rec {
>  
>        extraPath = optionals (stdenv.isLinux) (makeBinPath [ iproute2 iptables e2fsprogs xz xfsprogs procps util-linux git ]);
>  
> +      postPatch = ''
> +        patchShebangs .

generally we like for patchshebangs to be more targeted, as it can be quite expensive for large directories.
