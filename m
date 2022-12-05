From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Mon, 05 Dec 2022 20:51:07 +0000
Message-ID: <193216.rc1040082812@nixpkgs.nixlore.dev>
In-Reply-To: <193216.patch.7f114675cc89@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.patch.7f114675cc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040082812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
> @@ -0,0 +1,64 @@
> +{
> +  stdenv, fetchgit, lib, nim, which, writeScriptBin,
> +  # Options: nimbus_light_client, nimbus_validator_client, nimbus_signing_node
> +  makeTargets ? [ "nimbus_beacon_node" ],
> +  # WARNING: CPU optmizations that make binary not portable.
> +  nativeBuild ? false

```suggestion
{ stdenv
, fetchgit
, lib
, nim # version 1.6.10 is known to be stable and overriden in top-level
, which
, writeScriptBin
, makeTargets ? [ "nimbus_beacon_node" ],
  # WARNING: CPU optmizations that make binary not portable.
, nativeBuild ? false
```

makeTargets should be asserted instead to make sure it is not set to anything else.

We generally remove march native without options and gate avx, avx2, etc behind flags. Is that something the compile script support?
