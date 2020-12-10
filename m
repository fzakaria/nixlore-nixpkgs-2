From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 10 Dec 2020 17:09:01 +0000
Message-ID: <106574.rc540344713@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r540344713
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
> @@ -0,0 +1,281 @@
> [...]
> +        ''
> +          (
> +            echo '{ imports = ['
> +            printf "(%s)\n" "$(cat ${fileSystemsCfgFile})";
> +            printf "(%s)\n" "$(cat ${configFile})";
> +            echo ']; }'
> +          ) > $out
> +        '';

This is a bit weird. Since the datasets are dynamic, the config on disk needs to be dynamic too. It therefore merges the config passed in from https://github.com/NixOS/nixpkgs/pull/106574/files#diff-15d957b64e4bcfadbe6317cb441ec661eacac936af6e918f289cfffbb46444edR77-R89 with the `fileSystems` config generated based on the `datasets` provided.
