From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level.nix: add forbiddenDependenciesRegex option
Date: Fri, 02 Dec 2022 18:34:12 +0000
Message-ID: <203956.rc1038421485@nixpkgs.nixlore.dev>
In-Reply-To: <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
References: <203956@nixpkgs.nixlore.dev> <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203956#discussion_r1038421485
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/test.nix b/nixos/modules/system/activation/test.nix
> @@ -0,0 +1,27 @@
> [...]
> +    };
> +    documentation.enable = false;
> +    fileSystems."/".device = "ignore-root-device";
> +    boot.loader.grub.enable = false;
> +  });
> +  node-forbiddenDependencies-succeed = nixos ({ ... }: {
> +    system.forbiddenDependenciesRegex = "-dev$";
> +    system.extraDependencies = [ expect.dev ];

test added to make sure extraDependencies dev outputs work
