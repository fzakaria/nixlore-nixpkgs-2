From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbry: fix .desktop file
Date: Sat, 17 Apr 2021 10:25:58 +0000
Message-ID: <119671.rc615238232@nixpkgs.nixlore.dev>
In-Reply-To: <119671.patch.81738ebe8735@nixpkgs.nixlore.dev>
References: <119671@nixpkgs.nixlore.dev> <119671.patch.81738ebe8735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119671#discussion_r615238232
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -29,7 +29,7 @@ in appimageTools.wrapAppImage rec {
>      # Now, install assets such as the desktop file and icons
>      install -m 444 -D ${src}/lbry.desktop -t $out/share/applications
>      substituteInPlace $out/share/applications/lbry.desktop \
> -      --replace 'AppRun' '$out/bin/lbry'
> +      --replace 'AppRun' $out/bin/lbry

If you do a simple grep for AppRun over nixpkgs, you'll see most of the usage looks like this:

```
--replace 'Exec=AppRun' 'Exec=${pname}'
```

since we can't use `pname` here, because it differs, I suggest to just use this:

```suggestion
      --replace 'Exec=AppRun' 'Exec=lbry'
```
