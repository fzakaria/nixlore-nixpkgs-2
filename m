From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Use explicit setup subcommand
Date: Wed, 28 Sep 2022 06:06:13 +0000
Message-ID: <193152.rc981979368@nixpkgs.nixlore.dev>
In-Reply-To: <193152.rc981846122@nixpkgs.nixlore.dev>
References: <193152@nixpkgs.nixlore.dev> <193152.rc981846122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193152#discussion_r981979368
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -20,7 +20,7 @@ mesonConfigurePhase() {
>  
>      echo "meson flags: $mesonFlags ${mesonFlagsArray[@]}"
>  
> -    meson build $mesonFlags "${mesonFlagsArray[@]}"
> +    meson setup build $mesonFlags "${mesonFlagsArray[@]}"

Now you know why we deprecated `meson build`. :)

(There's no such thing as sub-subcommands. I guess it's technically possible given enough abuse of argparse, but certainly Meson doesn't use any such things.)
