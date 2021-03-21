From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update: 6.3 -> 6.4
Date: Sun, 21 Mar 2021 17:49:46 +0000
Message-ID: <117120.rc598314218@nixpkgs.nixlore.dev>
In-Reply-To: <117120.rc598310079@nixpkgs.nixlore.dev>
References: <117120@nixpkgs.nixlore.dev> <117120.rc598310079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117120#discussion_r598314218
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/default.nix b/pkgs/misc/emulators/wine/default.nix
> @@ -44,7 +44,7 @@
>    sdlSupport ? false,
>    faudioSupport ? false,
>    vkd3dSupport ? false,
> -  mingwSupport ? false,
> +  mingwSupport ? wineRelease != "stable",

@SFrijters It's nice to have enabled by default to avoid issues with basic anticheat software (See https://github.com/NixOS/nixpkgs/issues/103102). Arch Linux & Fedora also have this enabled by default:

- Fedora: https://src.fedoraproject.org/rpms/wine/blob/8e216ca407b6c0f78f65f36c5b068c6452701e55/f/wine.spec#_116
- Arch Linux: https://github.com/archlinux/svntogit-community/blob/2435e762eacd989c588200d7cf57d8f4fb2e0cf3/trunk/PKGBUILD#L44

Although `mingwSupport` is already enabled by default in the base build: https://github.com/NixOS/nixpkgs/pull/113146, so it shouldn't need to be configured here.
