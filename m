From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Add VMs support
Date: Wed, 02 Dec 2020 12:17:50 +0000
Message-ID: <105651.rc534123124@nixpkgs.nixlore.dev>
In-Reply-To: <105651.rc534047112@nixpkgs.nixlore.dev>
References: <105651@nixpkgs.nixlore.dev> <105651.rc534047112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105651#discussion_r534123124
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -14,6 +15,38 @@ let
> [...]
>      [ iptables ebtables ];
> +  lxd-agent = buildGoPackage rec {
> +    pname = "lxd-agent";
> +    version = "4.8";
> +
> +    goPackagePath = "github.com/lxc/lxd";
> +
> +    buildFlags = [ "-ldflags=-extldflags=-static" "-tags libsqlite3" ];

I had trouble figuring out quotation. We could do this. Not sure if there's any better solution.
```
-    buildFlags = [ "-ldflags=-extldflags=-static" "-tags libsqlite3" ];
+    buildFlags = [ "-ldflags=-extldflags=-static" "-ldflags=-s" "-ldflags=-w" "-tags libsqlite3" ];
```
