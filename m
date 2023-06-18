From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 18 Jun 2023 16:57:48 +0000
Message-ID: <238331.rc1233339499@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1233305043@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1233305043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1233339499
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5534,18 +5534,18 @@ with pkgs;
>    # example of an error which this fixes
>    # [Errno 8] Exec format error: './gdk3-scan'
>    mesonEmulatorHook =
> -    if (!stdenv.buildPlatform.canExecute stdenv.targetPlatform) then
> +    if (!lib.systems.canExecute stdenv.buildPlatform stdenv.targetPlatform) then

I added mesonEmulatorHook and it has to be targetPlatform, otherwise it'll always throw. 

AFAIK it's been working well with no issues for about a year
