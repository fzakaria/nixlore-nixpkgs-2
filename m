From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: add override for newer version
Date: Tue, 30 Nov 2021 00:12:28 +0000
Message-ID: <147780.rc758832357@nixpkgs.nixlore.dev>
In-Reply-To: <147780.rc757960511@nixpkgs.nixlore.dev>
References: <147780@nixpkgs.nixlore.dev> <147780.rc757960511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147780#discussion_r758832357
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -18383,7 +18383,6 @@ self: {
>         ];
>         description = "Shell script analysis tool";
>         license = lib.licenses.gpl3Only;
> -       hydraPlatforms = lib.platforms.none;

> Yes, I know. What is the correct way to remove this line?

I think they are non-configurable for the versioned attributes, but `doDistribute` would achieve the same *effect* after evaluation. In any case populating `hydraPlatforms` for this is not strictly necessary, since it is not poisonous: If `shellcheck` has `hydraPlatforms != []` (or unspecified), `shellcheck` and all its dependencies (including `ShellCheck_0_8_0`) will be built regardless of their individual `hydraPlatforms` lists.
