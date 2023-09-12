From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Tue, 12 Sep 2023 18:27:28 +0000
Message-ID: <251465.rc1323412296@nixpkgs.nixlore.dev>
In-Reply-To: <251465@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1323412296
X-GitHub-Login: gracicot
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

I'm not very proud of this code right there, but it actually works. I know there must be a better way. Can someone with a better knowledge of nix lang help me making this code more palatable? Thanks.
