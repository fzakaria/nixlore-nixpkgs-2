From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carla: fix --app-name for compatibility with NSM
Date: Mon, 04 Oct 2021 09:06:22 +0000
Message-ID: <140129.rc721175290@nixpkgs.nixlore.dev>
In-Reply-To: <140129.rc720400196@nixpkgs.nixlore.dev>
References: <140129@nixpkgs.nixlore.dev> <140129.rc720400196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140129#discussion_r721175290
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -44,6 +44,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patchPhase = ''
> +    # --with-appname="$0" is evaluated with $0=.carla-wrapped instead of carla. Fix that.
> +    for file in $(grep -rl -- '--with-appname="$0"' | grep -v "test.sh")
> +    do
> +        echo "Patching $file"
> +        filename="$(basename -- "$file")"
> +        sed -i "s/--with-appname=\"\$0\"/--with-appname=\"$filename\"/g" "$file"

Thanks, modified! (there were a small issue with escaping)
