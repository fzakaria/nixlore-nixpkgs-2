From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ithc: init at unstable-2022-06-07
Date: Mon, 25 Jul 2022 11:43:10 +0000
Message-ID: <181330.rc928787904@nixpkgs.nixlore.dev>
In-Reply-To: <181330.patch.7cfe5b129a8d@nixpkgs.nixlore.dev>
References: <181330@nixpkgs.nixlore.dev> <181330.patch.7cfe5b129a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181330#discussion_r928787904
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ithc/default.nix b/pkgs/os-specific/linux/ithc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    description = "Linux driver for Intel Touch Host Controller";
> +    homepage = "https://github.com/quo/ithc-linux";
> +    license = licenses.publicDomain;
> +    maintainers = with maintainers; [ aacebedo ];

```suggestion
    maintainers = with maintainers; [ aacebedo ];
    broken = kernel.kernelOlder "5.9";
```
