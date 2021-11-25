From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zen tweaks
Date: Thu, 25 Nov 2021 11:58:19 +0000
Message-ID: <147232.rc756827005@nixpkgs.nixlore.dev>
In-Reply-To: <147232.patch.9a94139d343a@nixpkgs.nixlore.dev>
References: <147232@nixpkgs.nixlore.dev> <147232.patch.9a94139d343a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147232#discussion_r756827005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cfs-zen-tweaks/default.nix b/pkgs/os-specific/linux/cfs-zen-tweaks/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +
> +  postInstall = ''
> +    chmod +x $out/lib/cfs-zen-tweaks/set-cfs-zen-tweaks.bash
> +    wrapProgram $out/lib/cfs-zen-tweaks/set-cfs-zen-tweaks.bash \
> +      --prefix PATH : ${gawk}/bin

It is only used here https://github.com/igo95862/cfs-zen-tweaks/blob/93b8cbac971d9d6cb1038716d05053f85f5d6e9f/set-cfs-zen-tweaks.bash#L36 so we can also patch it which is usually nicer than wrapping.
