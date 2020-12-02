From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Add VMs support
Date: Wed, 02 Dec 2020 10:12:42 +0000
Message-ID: <105651.rc534047693@nixpkgs.nixlore.dev>
In-Reply-To: <105651.patch.ef5bffcf1a68@nixpkgs.nixlore.dev>
References: <105651@nixpkgs.nixlore.dev> <105651.patch.ef5bffcf1a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105651#discussion_r534047693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -14,6 +15,38 @@ let
> [...]
> +    version = "4.8";
> +
> +    goPackagePath = "github.com/lxc/lxd";
> +
> +    buildFlags = [ "-ldflags=-extldflags=-static" "-tags libsqlite3" ];
> +
> +    src = fetchurl {
> +      url = "https://github.com/lxc/lxd/releases/download/lxd-${version}/lxd-${version}.tar.gz";

Just a question: Whats the difference with those compared to the github tarball?
