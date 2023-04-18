From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nova: init at 3.6.2
Date: Tue, 18 Apr 2023 14:01:08 +0000
Message-ID: <226840.rc1170088252@nixpkgs.nixlore.dev>
In-Reply-To: <226840.patch.d61e778a8bf7@nixpkgs.nixlore.dev>
References: <226840@nixpkgs.nixlore.dev> <226840.patch.d61e778a8bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226840#discussion_r1170088252
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nova/default.nix b/pkgs/applications/networking/cluster/nova/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      url = "https://github.com/FairwindsOps/nova/releases/download/${version}/nova_${version}_linux_${arch}.tar.gz";
> +      sha256 = sha256sum;
> +    };
> +
> +  setSourceRoot = "sourceRoot=`pwd`";
> +
> +  installPhase = ''
> +    tar -xvf $src

look in nixpkgs for `runHook preInstall` , you should run the pre and postInstall hooks
