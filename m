From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vowpal-wabbit: init at 8.9.2
Date: Wed, 17 Mar 2021 20:35:36 +0000
Message-ID: <116645.rc596362898@nixpkgs.nixlore.dev>
In-Reply-To: <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
References: <116645@nixpkgs.nixlore.dev> <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116645#discussion_r596362898
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchgit, cmake, boost169, zlib }:
> +
> +let
> +  version = "8.9.2";
> +in
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```

This will allow self-reference, you won't have to declare `version` in an `let ... in` block anymore.
