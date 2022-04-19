From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 19 Apr 2022 20:35:59 +0000
Message-ID: <158486.rc853464984@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r853464984
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/template.nix b/pkgs/applications/virtualization/singularity/template.nix
> @@ -0,0 +1,163 @@
> [...]
> +, bash
> +, coreutils
> +, which
> +, makeWrapper
> +, cryptsetup
> +, squashfsTools
> +, nvidia-docker # For nvidia-container-cli
> +, glibc # For ldconfig needed by nvidia-container-cli

Isn't it going to crash on NixOS with "Permission denied" anyway? And do we want to use nixpkgs' or the system ldconfig on non-NixOS?
