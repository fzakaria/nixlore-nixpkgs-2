From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Thu, 23 Feb 2023 02:05:19 +0000
Message-ID: <217728.rc1115176510@nixpkgs.nixlore.dev>
In-Reply-To: <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1115176510
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,95 +1,96 @@
> [...]
>    ];
>  
> -  installFlags = [
> -    "localstatedir=\${TMPDIR}"
> -    "plymouthd_confdir=${placeholder "out"}/etc/plymouth"
> -    "plymouthd_defaultsdir=${placeholder "out"}/share/plymouth"
> -    "sysconfdir=${placeholder "out"}/etc"
> +  patches = [

`patches` typically go after `src`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887. I have seen several times people adding a `patches` section with a new patch, not realizing there was already one in the bottom, resulting in an eval error.
