From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybird: unstable-2022-07-20 -> unstable-2022-08-14, add nixos test
Date: Sat, 17 Sep 2022 23:15:04 +0000
Message-ID: <186990.rc973638099@nixpkgs.nixlore.dev>
In-Reply-To: <186990.patch.75ae3f6d569e@nixpkgs.nixlore.dev>
References: <186990@nixpkgs.nixlore.dev> <186990.patch.75ae3f6d569e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186990#discussion_r973638099
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -8,25 +8,26 @@
> [...]
>  
>    # Remember to update `serenity` too!
>    src = fetchFromGitHub {
>      owner = "awesomekling";
>      repo = "ladybird";
> -    rev = "9e3a1f47d484cee6f23c4dae6c51750af155a8fc";
> -    hash = "sha256-1cPWpPvjM/VcVUEf2k+MvGvTgZ3Fc4LFHZCLh1wU78Y=";
> +    rev = "35a6f69d65fcdb17fb9f84247fe8caf2b49f7c7d";

FYI, upstream issue 36 referenced in the installPhase and preFixup steps was addressed (hopefully in a way that jives with nixpkgs) in <https://github.com/SerenityOS/ladybird/commit/7c859618e097cffceee67c170779a6b03d3837c0>

It should also eliminate the need to pass SERENITY_SOURCE_DIR as a postFixup, as the app will search in `<app location>/../share/res` for resources instead of expecting the env var to point somewhere useful.
