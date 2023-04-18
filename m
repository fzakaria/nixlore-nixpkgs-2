From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nova: init at 3.6.2
Date: Tue, 18 Apr 2023 13:58:16 +0000
Message-ID: <226840.rc1170084061@nixpkgs.nixlore.dev>
In-Reply-To: <226840.patch.d61e778a8bf7@nixpkgs.nixlore.dev>
References: <226840@nixpkgs.nixlore.dev> <226840.patch.d61e778a8bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226840#discussion_r1170084061
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nova/default.nix b/pkgs/applications/networking/cluster/nova/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    else if arch == "arm64"
> +    then "4d993e3d975adeeb16c9b8b07558fd46b78f39e2900252243ebc4c845bdc26e9"
> +    else (assert false "Invalid architecture"; "");
> +
> +  src = fetchurl {
> +      url = "https://github.com/FairwindsOps/nova/releases/download/${version}/nova_${version}_linux_${arch}.tar.gz";
> +      sha256 = sha256sum;
> +    };

It's always preferable to build from source, where archs don't make a difference. Otherwise, the package should be named `nova-bin`. You may find [this](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md) helpful if you intend to build from source.
