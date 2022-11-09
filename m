From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvtop: 2.0.4 -> 3.0.1
Date: Wed, 09 Nov 2022 21:17:43 +0000
Message-ID: <199894.rc1018422660@nixpkgs.nixlore.dev>
In-Reply-To: <199894.rc1015304960@nixpkgs.nixlore.dev>
References: <199894@nixpkgs.nixlore.dev> <199894.rc1015304960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199894#discussion_r1018422660
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -1,66 +1,81 @@
> [...]
> -  # ordering of fixups is important
> -  postFixup = (lib.optionalString amd amd-postFixup) + (lib.optionalString nvidia nvidia-postFixup);
>  
>    doCheck = true;
>  
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/nvtop.desktop \
> +      --replace 'Exec=nvtop' "Exec=$out/bin/nvtop" \

Thanks for the review.
Indeed, I removed this change.
