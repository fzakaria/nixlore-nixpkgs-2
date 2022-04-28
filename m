From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 28 Apr 2022 10:38:15 +0000
Message-ID: <158486.rc860738690@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc859994155@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc859994155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r860738690
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/template.nix b/pkgs/applications/virtualization/singularity/template.nix
> @@ -0,0 +1,187 @@
> [...]
> +, nvidia-docker # For nvidia-container-cli
> +, glibc # For ldconfig needed by nvidia-container-cli
> +, go
> +, buildGoModule
> +, pname
> +, version
> +, src
> +, projectName # "apptainer" or "singularity"

> * name their "template" as `generic.nix`

That sounds quite common. I'll do the renaming after addressing the above suggestions.


> * their template has the form `{ version, variant, etc }: { lib, stdenv, actualOverridableBuildInputs, etc }: ...`, where the first part of the arguments apparently is not overriddable with `.override`

After doing a `Ctrl+r` searching with the VSCode, it seems that this isn't a unified practice. Besides, `callPackage ({version}: { lib, stdenv }: stdenv.mkDerivation { ...; }) { version = "0.1.0"; } { }` will cause the resulting package to loose the `.override` functionality. (calling the first layer and then do `callPackage` may solve the problem, but I haven't try that before.) After putting the version stuff into the first attrset, we still need to do the overriding due to the `buildGoModule` issue #86349.
