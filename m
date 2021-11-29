From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: add override for newer version
Date: Mon, 29 Nov 2021 13:10:16 +0000
Message-ID: <147780.rc758345900@nixpkgs.nixlore.dev>
In-Reply-To: <147780.rc757960511@nixpkgs.nixlore.dev>
References: <147780@nixpkgs.nixlore.dev> <147780.rc757960511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147780#discussion_r758345900
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -18383,7 +18383,6 @@ self: {
>         ];
>         description = "Shell script analysis tool";
>         license = lib.licenses.gpl3Only;
> -       hydraPlatforms = lib.platforms.none;

> `doDistribute` doesn't affect the source, just the evaluation result, what exactly did not work?

I thought `doDistribute` would remove `hydraPlatforms = lib.platforms.none;` but setting it and regenerating didn't produce any changes.

> Changes in `hackage-packages.nix` will be rolled back.

Yes, I know. What is the correct way to remove this line?
