From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyDesktopItems: Use bin output
Date: Mon, 21 Mar 2022 14:08:06 +0000
Message-ID: <163516.rc831148356@nixpkgs.nixlore.dev>
In-Reply-To: <163516.patch.f4f109845551@nixpkgs.nixlore.dev>
References: <163516@nixpkgs.nixlore.dev> <163516.patch.f4f109845551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163516#discussion_r831148356
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/copy-desktop-items.sh b/pkgs/build-support/setup-hooks/copy-desktop-items.sh
> @@ -30,12 +30,14 @@ copyDesktopItems() {
>  
>      for desktopItem in $desktopItems; do
>          if [[ -f "$desktopItem" ]]; then
> -            echo "Copying '$desktopItem' into '$out/share/applications'"
> -            install -D -m 444 -t "$out"/share/applications "$desktopItem"
> +            echo \
> +              "Copying '$desktopItem' into '${!outputBin}/share/applications'"

Maybe stick this in a variable to avoid repeating it everywhere?
