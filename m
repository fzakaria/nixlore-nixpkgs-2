From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Thu, 07 Dec 2023 08:05:03 +0000
Message-ID: <251465.rc1418533119@nixpkgs.nixlore.dev>
In-Reply-To: <251465.patch.810da0480b8b@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.patch.810da0480b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1418533119
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    # Since vcpkg already creates $HOME/.vcpkg/ we use that to create a root where vcpkg can write into.
> +    vcpkgScript = writeShellScript "vcpkg" ''
> +      vcpkg_writable_path="$HOME/.vcpkg/root/"
> +
> +      VCPKG_ROOT="@out@/share/vcpkg" ${vcpkg-tool}/bin/vcpkg \
> +        --x-downloads-root=$vcpkg_writable_path/downloads \
> +        --x-buildtrees-root=$vcpkg_writable_path/buildtrees \
> +        --x-packages-root=$vcpkg_writable_path/packages \

```suggestion
        --x-downloads-root="$vcpkg_writable_path"/downloads \
        --x-buildtrees-root="$vcpkg_writable_path"/buildtrees \
        --x-packages-root="$vcpkg_writable_path"/packages \
```
