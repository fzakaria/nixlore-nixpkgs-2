From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 24 May 2022 04:00:52 +0000
Message-ID: <158486.rc880036916@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc859994155@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc859994155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r880036916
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

> Here's another question I have, simply because I'm unaware: it seems like a convention, that expressions shipping multiple versions
> 
>     * name their "template" as `generic.nix`,
> 
>     * their template has the form `{ version, variant, etc }: { lib, stdenv, actualOverridableBuildInputs, etc }: ...`, where the first part of the arguments apparently is not overriddable with `.override`
> 
> 
> I have no clue why people do that, nor if it's an actual convention rather than cargo cult - but I'd probably find answers prior to introducing the new pattern. What do you think?

Solved.
