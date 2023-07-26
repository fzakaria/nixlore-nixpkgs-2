From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knxd: init at 0.14.59
Date: Wed, 26 Jul 2023 22:33:53 +0000
Message-ID: <244694.rc1275545804@nixpkgs.nixlore.dev>
In-Reply-To: <244694.patch.f5a0d549d3f8@nixpkgs.nixlore.dev>
References: <244694@nixpkgs.nixlore.dev> <244694.patch.f5a0d549d3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244694#discussion_r1275545804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/knxd/default.nix b/pkgs/servers/knxd/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i '2i echo ${version}; exit' tools/version.sh
> +    sed -i '2i exit' tools/get_libfmt
> +  '';
> +
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +

This is not the default?
