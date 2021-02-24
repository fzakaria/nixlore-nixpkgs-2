From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Wed, 24 Feb 2021 16:22:23 +0000
Message-ID: <114000.rc582102354@nixpkgs.nixlore.dev>
In-Reply-To: <114000.patch.dd8805658ec2@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.patch.dd8805658ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r582102354
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,64 +1,119 @@
> [...]
> +      url = "https://gitlab.freedesktop.org/plymouth/plymouth/-/commit/b406b0895a95949db2adfedaeda451f36f2b51c3.patch";
> +      sha256 = "/UBImNuFO0G/oxlttjGIXon8YXMXlc9XU8uVuR9QuxY=";
> +    })
>    ];
>  
>    postPatch = ''
> +    # Make default theme bgrt
> +    sed -i -e 's/spinner/bgrt/g' src/plymouthd.defaults

Do we need this, given the nixos option sets it as the default?
