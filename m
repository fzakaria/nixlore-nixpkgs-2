From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvtop: 2.0.4 -> 3.0.1
Date: Mon, 07 Nov 2022 11:24:04 +0000
Message-ID: <199894.rc1015306344@nixpkgs.nixlore.dev>
In-Reply-To: <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
References: <199894@nixpkgs.nixlore.dev> <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199894#discussion_r1015306344
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -1,66 +1,81 @@
> [...]
> -  postFixup = (lib.optionalString amd amd-postFixup) + (lib.optionalString nvidia nvidia-postFixup);
>  
>    doCheck = true;
>  
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/nvtop.desktop \
> +      --replace 'Exec=nvtop' "Exec=$out/bin/nvtop" \
> +      --replace 'Icon=nvtop' "Icon=$out/share/icons/nvtop.svg"

I think this is a bad idea, because desktop files can be copied to $HOME and bitrot. Suggestion: create a symlink from `$out/share/pixmaps/nvtop.svg` to `$out/share/icons/nvtop.svg` and DEs should be able to pick it up.
