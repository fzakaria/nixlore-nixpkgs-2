From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Wed, 22 Nov 2023 19:13:05 +0000
Message-ID: <221628.rc1402598748@nixpkgs.nixlore.dev>
In-Reply-To: <221628.patch.295a32a6b18d@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev> <221628.patch.295a32a6b18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1402598748
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-identity-broker/package.nix b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ dpkg makeWrapper openjdk11 zip ];
> +
> +  unpackCmd = ''
> +    mkdir -p root
> +    dpkg-deb -x $curSrc root
> +  '';

`dpkg` now has a `unpackCmdHooks` so just adding it to `nativeBuildInputs` is enough
