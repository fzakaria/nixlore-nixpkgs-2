From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add version 3.2.169 of jx
Date: Thu, 12 Aug 2021 09:19:47 +0000
Message-ID: <131664.rc687539190@nixpkgs.nixlore.dev>
In-Reply-To: <131664.patch.be52aded70c7@nixpkgs.nixlore.dev>
References: <131664@nixpkgs.nixlore.dev> <131664.patch.be52aded70c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131664#discussion_r687539190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/jx/v2.nix b/pkgs/applications/networking/cluster/jx/v2.nix
> @@ -0,0 +1,26 @@
> [...]
> +let
> +  buildJX = callPackage ./jx.nix {};
> +  version = "2.1.155";
> +  rev = "v"+version;
> +in
> +  buildJX {
> +    pname = "jx-2";
> +    inherit version;

```suggestion
{ callPackage, installShellFiles }:

callPackage ./jx.nix {
  pname = "jx-2";
  version = "2.1.155";
```
