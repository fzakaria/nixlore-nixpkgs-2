From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otc-auth: init at 2.0.3
Date: Thu, 24 Aug 2023 21:53:59 +0000
Message-ID: <251125.rc1304910555@nixpkgs.nixlore.dev>
In-Reply-To: <251125.patch.7baec19b10da@nixpkgs.nixlore.dev>
References: <251125@nixpkgs.nixlore.dev> <251125.patch.7baec19b10da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251125#discussion_r1304910555
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/otc-auth/default.nix b/pkgs/tools/admin/otc-auth/default.nix
> @@ -0,0 +1,31 @@
> +{ pkgs, lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "otc-auth";
> +  version = "2.0.3";
> +
> +  src = pkgs.fetchFromGitHub {

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
  pname = "otc-auth";
  version = "2.0.3";

  src = fetchFromGitHub {
```

For packages, you need to explicitly add each dependencies in the imports without referencing pkgs.
