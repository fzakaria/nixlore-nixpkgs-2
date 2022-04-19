From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 19 Apr 2022 20:01:11 +0000
Message-ID: <158486.rc853440237@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r853440237
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/template.nix b/pkgs/applications/virtualization/singularity/template.nix
> @@ -0,0 +1,163 @@
> [...]
> +, doCheck ? true
> +, withoutSuid ? true # Required to run containers without suid
> +, enableNvidiaContainerCli ? true
> +}:
> +
> +with lib;
> +let
> +  propagatedBuildInputs = [ coreutils squashfsTools bash ];

Does it really need `propagatedBuildInputs`? I think the absolute paths to `mksquashfs`&c get recorded in `singularity.conf`. I see `propagatedBuildInputs` were present in the previous expression, but maybe we can drop them?
