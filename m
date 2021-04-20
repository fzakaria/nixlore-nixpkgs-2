From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Add VMs support
Date: Tue, 20 Apr 2021 19:23:30 +0000
Message-ID: <105651.rc616972311@nixpkgs.nixlore.dev>
In-Reply-To: <105651.patch.ef5bffcf1a68@nixpkgs.nixlore.dev>
References: <105651@nixpkgs.nixlore.dev> <105651.patch.ef5bffcf1a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105651#discussion_r616972311
X-GitHub-Login: SuperSandro2000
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

```suggestion
    buildFlags = [ "-ldflags=-extldflags=-static" "-ldflags=-s -w" "-tags libsqlite3" ];
```
