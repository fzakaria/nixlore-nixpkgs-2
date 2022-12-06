From: "zah" <zah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 09:12:12 +0000
Message-ID: <193216.rc1040690077@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040082812@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040082812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040690077
X-GitHub-Login: zah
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

I'm the lead developer of Nimbus.

The derivation here is already doing a reasonable thing by disabling `-march=native` by default. Our build scripts currently don't offer flags for enabling specific CPU features such as AVX, AVX2, etc. We can add some of these in the future. For now, the only option is to enable `-march=native`.
