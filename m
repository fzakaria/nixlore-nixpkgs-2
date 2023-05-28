From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: use system botan
Date: Sun, 28 May 2023 08:13:26 +0000
Message-ID: <234220.rc1208421779@nixpkgs.nixlore.dev>
In-Reply-To: <234220.rc1207248423@nixpkgs.nixlore.dev>
References: <234220@nixpkgs.nixlore.dev> <234220.rc1207248423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234220#discussion_r1208421779
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -38,8 +39,20 @@ stdenv.mkDerivation {
> [...]
>      qtwebsockets
>      qt5compat
> +    botan2
>    ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
>  
> +  postPatch = ''
> +    substituteInPlace ./libraries/botan/botan.pri \
> +      --replace "PKGCONFIG += botan-2" ""

Oh, how silly of me. I was playing around directly in https://github.com/pbek/QOwnNotes/blob/main/default.nix and my direnv from the `shell.nix` (which was Qt5) seems to conflict with Qt6 from the nix-build command! It really works, thank you very much!
