From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix desktop file and icon for variants
Date: Sat, 07 Jan 2023 16:45:16 +0000
Message-ID: <208315.rc1064023445@nixpkgs.nixlore.dev>
In-Reply-To: <208315.patch.645253e62fdc@nixpkgs.nixlore.dev>
References: <208315@nixpkgs.nixlore.dev> <208315.patch.645253e62fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208315#discussion_r1064023445
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -166,10 +166,10 @@ let
> [...]
>        desktopItem = makeDesktopItem ({
> -        name = applicationName;
> -        exec = "${launcherName} %U";
> +        name = launcherName;
> +        exec = "${launcherName} --name ${wmClass} %U";
>          inherit icon;
> -        desktopName = "${desktopName}${nameSuffix}";
> +        desktopName = "${desktopName}";

```suggestion
        inherit desktopName;
```
