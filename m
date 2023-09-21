From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sunpaper: add meta.mainProgram, fix license, and other cleanup
Date: Thu, 21 Sep 2023 20:36:20 +0000
Message-ID: <256437.rc1333575383@nixpkgs.nixlore.dev>
In-Reply-To: <256437.patch.9b1f0cc4e9f4@nixpkgs.nixlore.dev>
References: <256437@nixpkgs.nixlore.dev> <256437.patch.9b1f0cc4e9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256437#discussion_r1333575383
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunpaper/package.nix b/pkgs/by-name/su/sunpaper/package.nix
> @@ -5,33 +5,37 @@
> [...]
>    ];
>  
>    postPatch = ''
>      substituteInPlace sunpaper.sh \
> -      --replace "sunwait" "${sunwait}/bin/sunwait" \
> -      --replace "setwallpaper" "${wallutils}/bin/setwallpaper" \
> +      --replace "sunwait" "${lib.getExe sunwait}" \
> +      --replace "setwallpaper" "${lib.getExe' wallutils "setwallpaper"}" \

Learning something new every day.
