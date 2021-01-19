From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [backport: 20.09] darwin (Big Sur): tbd based stdenv
Date: Tue, 19 Jan 2021 13:18:49 +0000
Message-ID: <105799.rc560169112@nixpkgs.nixlore.dev>
In-Reply-To: <105799.patch.0c4938451157@nixpkgs.nixlore.dev>
References: <105799@nixpkgs.nixlore.dev> <105799.patch.0c4938451157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105799#discussion_r560169112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/print-reexports/default.nix b/pkgs/os-specific/darwin/apple-sdk/print-reexports/default.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, libyaml }:
> +
> +stdenv.mkDerivation {
> +  name = "print-reexports";
> +  src = stdenv.lib.sourceFilesBySuffices ./. [".c"];

```suggestion
  src = lib.sourceFilesBySuffices ./. [".c"];
```
