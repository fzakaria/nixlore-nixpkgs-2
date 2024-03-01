From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splatmoji: init at 1.2.0
Date: Fri, 01 Mar 2024 18:01:50 +0000
Message-ID: <211874.rc1509357289@nixpkgs.nixlore.dev>
In-Reply-To: <211874.patch.25b11158150e@nixpkgs.nixlore.dev>
References: <211874@nixpkgs.nixlore.dev> <211874.patch.25b11158150e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211874#discussion_r1509357289
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/splatmoji/default.nix b/pkgs/applications/misc/splatmoji/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -R build/usr/* $out
> +
> +    patchShebangs $out/bin/splatmoji
> +    # splatmoji refers to its lib and data by absolute path
> +    sed -i "s:/usr/lib/splatmoji:$out/lib/splatmoji:g" $out/bin/splatmoji
> +    sed -i -r "s:/usr/share/+splatmoji:$out/share/splatmoji:g" $out/lib/splatmoji/functions

use `substituteInPlace --replace`
