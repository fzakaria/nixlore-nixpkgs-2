From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Thu, 02 Jun 2022 06:54:29 +0000
Message-ID: <170355.rc887621106@nixpkgs.nixlore.dev>
In-Reply-To: <170355.rc873165626@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev> <170355.rc873165626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#discussion_r887621106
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

> The more questionable aspect is whether koreader supports variable fonts. It seems to have the individual TTF file names names [hard-coded](https://github.com/koreader/koreader/blob/master/frontend/ui/font.lua#L39). When I run koreader it crashes with the message ` frontend/ui/font.lua:353: attempt to index local 'face' (a nil value)`. This could be because it doesn't like the variable fonts I have installed.

No, that means it couldn't find the fonts.

I get the same error above with this PR.

If I revert this PR I don't get the error.

> Ah, I see. koreader should probably fetch the noto fonts itself in a private derivation

Yeah, I'm not excited about this but I don't see any other way considering the hardcoded font names in koreader.  That project already has an astonishing level of pinning/vendoring going on.  I will write the PR to remove the `koreader`->`noto-fonts` dependency and have `koreader` do its own separate `fetchurl` to get the fonts.  I'm leaving town tomorrow morning and if I try to get it done before then I will end up doing a sloppy/rushed job.  This will need to wait until mid/late next week.  Feel free to ping me or open a bug and assign it to me as a reminder.

My interest in the nixpkgs koreader expression is partly to be able to hack on koreader using nixpkgs for the builds, but also partly to see if nixpkgs can offer a better way to manage the 50+ projects they currently pull in -- sort of analogous to [NixWRT](https://github.com/telent/nixwrt).  I'm starting to realize that koreader is almost a tiny Linux distribution, just like OpenWRT is.   Unfortunately just convincing their CMake machinery to use pre-downloaded tarballs (instead of insisting on downloading them itself) has been so difficult that my enthusiasm for the endeavor is waning.
