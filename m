From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi: Add option to symlink dmenu
Date: Sun, 21 Mar 2021 03:50:56 +0000
Message-ID: <107146.rc598216012@nixpkgs.nixlore.dev>
In-Reply-To: <107146.patch.5135e13a6503@nixpkgs.nixlore.dev>
References: <107146@nixpkgs.nixlore.dev> <107146.patch.5135e13a6503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107146#discussion_r598216012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/wrapper.nix b/pkgs/applications/misc/rofi/wrapper.nix
> @@ -29,6 +29,8 @@ symlinkJoin {
>        ${lib.optionalString (theme != null) ''--add-flags "-theme ${theme}"''} \
>        ${lib.optionalString (plugins != []) ''--add-flags "-plugin-path $out/lib/rofi"''}
>  
> +    ${lib.optionalString symlink-dmenu ''ln -s ${rofi-unwrapped}/bin/rofi $out/bin/dmenu''}

```suggestion
    ${lib.optionalString symlink-dmenu "ln -s ${rofi-unwrapped}/bin/rofi $out/bin/dmenu"}
```
