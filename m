From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Wed, 13 Sep 2023 02:51:59 +0000
Message-ID: <251465.rc1323871997@nixpkgs.nixlore.dev>
In-Reply-To: <251465.rc1323412296@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.rc1323412296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1323871997
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcpkg/default.nix b/pkgs/development/tools/vcpkg/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +        --x-buildtrees-root=$vcpkg_writable_path/buildtrees \
> +        --x-packages-root=$vcpkg_writable_path/packages \
> +        "$@"
> +      '';
> +    in ''
> +      mkdir -p $out/bin $out/share/vcpkg/scripts/buildsystems
> +      cp --preserve=mode -r ./{docs,ports,triplets,scripts,.vcpkg-root,versions,LICENSE.txt} $out/share/vcpkg/
> +      sed "s:\''$out:$out:" ${vcpkgScript} > $out/bin/vcpkg

I have a feeling you should try `substituteAll`.
