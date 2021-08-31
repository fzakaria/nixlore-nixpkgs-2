From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: install missing tools
Date: Tue, 31 Aug 2021 22:00:11 +0000
Message-ID: <136174.rc699702417@nixpkgs.nixlore.dev>
In-Reply-To: <136174.rc699692459@nixpkgs.nixlore.dev>
References: <136174@nixpkgs.nixlore.dev> <136174.rc699692459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136174#discussion_r699702417
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -33,6 +42,12 @@ stdenv.mkDerivation rec {
>      export GOCACHE=$TMPDIR/go-cache
>    '';
>  
> +  postInstall = ''
> +    install -Dm755 ../vendor/avb/aftltool.py -t $out/bin
> +    install -Dm755 ../vendor/avb/avbtool.py -t $out/bin
> +    install -Dm755 ../vendor/mkbootimg/mkbootimg.py $out/bin/mkbootimg

There is a [patch](https://build.opensuse.org/package/view_file/hardware/android-tools/fix-install-python-tools.patch?expand=1) that applied on openSUSE package which also installs these tools and keeps `.py` suffix but not sure OBS is reproducible.
