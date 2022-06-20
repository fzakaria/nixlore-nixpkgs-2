From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Mon, 20 Jun 2022 11:34:18 +0000
Message-ID: <170355.rc901564211@nixpkgs.nixlore.dev>
In-Reply-To: <170355.rc873165626@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev> <170355.rc873165626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#discussion_r901564211
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -11,32 +11,48 @@
> [...]
> -        local out_ttf=$out/share/fonts/truetype/noto
> -        install -m444 -Dt $out_ttf phaseIII_only/unhinted/ttf/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf phaseIII_only/hinted/ttf/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf unhinted/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf hinted/*/*-${weights}.ttf
> +        fc-scan ./unhinted -f '"%{fullname[0]}","%{file}"\n' > scan.csv
> +        python $analyzeScan
> +        local out_ttf=$out/share/fonts/google-noto

> Unfortunately just convincing their CMake machinery to use pre-downloaded tarballs (instead of insisting on downloading them itself) has been so difficult

I've finally made some real progress on this.  Hope to have a draft PR shortly.
