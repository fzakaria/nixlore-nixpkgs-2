From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sat, 06 Aug 2022 17:21:34 +0000
Message-ID: <185427.rc939553019@nixpkgs.nixlore.dev>
In-Reply-To: <185427.patch.712af312579d@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.patch.712af312579d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939553019
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  unpackPhase = "true";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share
> +    dpkg -x $src $out/tmp
> +    sed -i 's/Exec=cinny/Exec=cinny-desktop/g' $out/tmp/usr/share/applications/cinny.desktop
> +    cp $out/tmp/usr/bin/cinny $out/bin/cinny-desktop

Please use `install -Dm755` to install executables. It would also be preferable to use it to install other files where possible.
