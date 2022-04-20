From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 00:26:17 +0000
Message-ID: <158486.rc853628945@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc853440237@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc853440237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r853628945
X-GitHub-Login: jbedo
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

 Yes it can probably be dropped now that the absolute paths are in the config.
