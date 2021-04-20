From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Add VMs support
Date: Tue, 20 Apr 2021 19:58:44 +0000
Message-ID: <105651.rc616992620@nixpkgs.nixlore.dev>
In-Reply-To: <105651.rc616972311@nixpkgs.nixlore.dev>
References: <105651@nixpkgs.nixlore.dev> <105651.rc616972311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105651#discussion_r616992620
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -15,18 +16,49 @@ let
> [...]
> +  lxd-agent = buildGoPackage rec {
> +    inherit version src;
> +
> +    pname = "lxd-agent";
> +
> +    goPackagePath = "github.com/lxc/lxd";
> +
> +    buildFlags = [ "-ldflags=-extldflags=-static" "-ldflags=-s" "-ldflags=-w" "-tags libsqlite3" ];

This gives me a build error
