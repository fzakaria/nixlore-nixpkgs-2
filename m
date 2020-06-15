From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ArchiSteamFarm: 4.2.0.6 -> 4.2.2.1
Date: Mon, 15 Jun 2020 04:16:22 +0000
Message-ID: <90219.rc439922334@nixpkgs.nixlore.dev>
In-Reply-To: <90219.rc439857810@nixpkgs.nixlore.dev>
References: <90219@nixpkgs.nixlore.dev> <90219.rc439857810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90219#discussion_r439922334
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -1,51 +1,41 @@
> [...]
>        --add-flags "--path ~/.config/asf" \
>        --run "mkdir -p ~/.config/asf" \
>        --run "cd ~/.config/asf" \
>        --run "[ -d config ] || cp --no-preserve=mode -r $dist/config ." \
>        --run "[ -d logs ] || cp --no-preserve=mode -r $dist/logs ." \
>        --run "[ -d plugins ] || cp --no-preserve=mode -r $dist/plugins ." \
> -      --run "[ -d www ] || cp --no-preserve=mode -r $dist/www ." \
> +      --run "ln -sf $dist/www ."

@veprbl We need to rewrite www unconditionally, so user will have an updated ASF-ui on new ASF release in nixpkgs. Also it should be safe, since we ensure `cd ~/.config/asf` is done
