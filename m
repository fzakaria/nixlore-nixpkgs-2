From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 11:24:17 +0000
Message-ID: <251115.c1691496080@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691496080
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Each and every user is free to use the `.override { . . . }` design pattern.
> 
> Also, it would be ridiculous to create a new "package" (i.e. entry on `top-level/all-packages.nix`) for each 2^19 Boolean flag combinations of this single package.
> 
> Just create two or at most three entries for the most common and/or interesting use cases and the rest is left as an exercise to the user.

The original idea was that the removal of waybar-hyprland was irreplaceable without a custom patch phase and a rebuild for every Hyprland user whenever waybar's source got bumped. I do understand your point, but it's more beneficial to allow users to benefit from the binary cache if they have to rely on rebuilds to make the program functional.

The implementation of waybar-experimental is more logical as *experimental* patches are something any user might want to access regardless of their compositor, so I think the experimentalPatches warranting its own package is valid.
