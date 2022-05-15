From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Sun, 15 May 2022 22:48:20 +0000
Message-ID: <170355.rc873239864@nixpkgs.nixlore.dev>
In-Reply-To: <170355.rc873165626@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev> <170355.rc873165626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#discussion_r873239864
X-GitHub-Login: sternenseemann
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

Sorry, my comment was more (or less?) concrete than that: The `koreader` derivation assumes this at the moment which should be easy to fix:

https://github.com/NixOS/nixpkgs/blob/fbdc30b994138a9e82fdb08b21781ab45fd81ef3/pkgs/applications/misc/koreader/default.nix#L46-L48
