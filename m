From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node2nix: Remove `node_` prefix in buildNodePackage
Date: Wed, 14 Jul 2021 00:01:15 +0000
Message-ID: <129697.rc669187302@nixpkgs.nixlore.dev>
In-Reply-To: <129697.patch.7f55664079f9@nixpkgs.nixlore.dev>
References: <129697@nixpkgs.nixlore.dev> <129697.patch.7f55664079f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129697#discussion_r669187302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -160,6 +160,14 @@ let
>  
>      node2nix = super.node2nix.override {
>        buildInputs = [ pkgs.makeWrapper ];
> +      # We need to apply a patch to the source, but buildNodePackage doesn't allow patches.
> +      # So we pin the patched commit instead. The commit actually contains two other newer commits
> +      # since the last (1.9.0) release, but actually this is a good thing since one of them is a
> +      # Hydra-specific fix.
> +      src = builtins.fetchTarball {

```suggestion
      src = fetchTarball {
```
