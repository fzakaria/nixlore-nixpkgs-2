From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Fri, 08 Jul 2022 15:29:21 +0000
Message-ID: <158486.rc916927791@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r916927791
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,198 @@
> +# Configurations that should only be overrided by
> +# overrideAttrs

~~I got out of sync and need to think again what the current code does, but an immediate note about this comment:  `overrideAttrs` overrides arguments to `mkDerivation` (i.e. what goes into `{ ... }` in `mkDerivation { ... }`) and not `callPackage` arguments~~

EDIT: Ah, that's right, all of these go into attributes of the derivation, sorry about the noise
