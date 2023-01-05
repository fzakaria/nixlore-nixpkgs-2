From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: prefix PATH of fuse
Date: Thu, 05 Jan 2023 13:11:37 +0000
Message-ID: <164894.rc1062459817@nixpkgs.nixlore.dev>
In-Reply-To: <164894.patch.1502634e1afa@nixpkgs.nixlore.dev>
References: <164894@nixpkgs.nixlore.dev> <164894.patch.1502634e1afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164894#discussion_r1062459817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -40,8 +40,13 @@ buildGoModule rec {
> [...]
> -      wrapProgram $out/bin/rclone --prefix LD_LIBRARY_PATH : "${fuse}/lib"
> +    '' + lib.optionalString (enableCmount && !stdenv.isDarwin)
> +      # use --suffix here to ensure we don't shadow /run/wrappers/bin/fusermount,
> +      # as the setuid wrapper is required as non-root on NixOS.
> +      ''
> +      wrapProgram $out/bin/rclone \
> +                  --suffix PATH : "${lib.makeBinPath [ fuse ] }" \
> +                  --prefix LD_LIBRARY_PATH : "${fuse}/lib"

```suggestion
        --suffix PATH : "${lib.makeBinPath [ fuse ] }" \
        --prefix LD_LIBRARY_PATH : "${fuse}/lib"
```
Also not sure if we need the LD_LIBRARY_PATH here at all
