From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtspell: init at 1.0.1
Date: Tue, 03 Oct 2023 17:18:26 +0000
Message-ID: <258143.rc1344463591@nixpkgs.nixlore.dev>
In-Reply-To: <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
References: <258143@nixpkgs.nixlore.dev> <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258143#discussion_r1344463591
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtspell/default.nix b/pkgs/development/libraries/qtspell/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    ++ lib.optional withDocs doxygen;
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with lib;{
> +    description = "Provides spell-checking to Qt's text widgets, using the enchant spell-checking library";
> +    homepage = "https://github.com/manisandro/qtspell";
> +    maintainers = with maintainers; [ dansbandit ];

Add meta info of platform
```
platforms = platforms.linux;
```

build failed on darwin [1](https://logs.ofborg.org/?key=nixos/nixpkgs.258143&attempt_id=c7bcb68f-1800-4857-a297-d1a4730742b7)
