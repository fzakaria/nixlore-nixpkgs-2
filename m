From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix escape on updateScript of fluxcd, k3s, linode-cli
Date: Sun, 03 Oct 2021 00:36:45 +0000
Message-ID: <140300.rc720747459@nixpkgs.nixlore.dev>
In-Reply-To: <140300.patch.bf2a70691bbe@nixpkgs.nixlore.dev>
References: <140300@nixpkgs.nixlore.dev> <140300.patch.bf2a70691bbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140300#discussion_r720747459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/update.sh b/pkgs/applications/networking/cluster/fluxcd/update.sh
> @@ -14,7 +14,9 @@ SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/fluxcd/flux2/archi
>  SPEC_SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/fluxcd/flux2/releases/download/${TAG}/manifests.tar.gz)
>  
>  setKV () {
> -  sed -i "s/$1 = \".*\"/$1 = \"$2\"/" ./default.nix

```
   sed -i "s|$1 = \".*\"|$1 = \"$2\"|" ./default.nix
```
that should be easier.
