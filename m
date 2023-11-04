From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sat, 04 Nov 2023 02:00:01 +0000
Message-ID: <238331.rc1382315387@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1381402712@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1381402712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1382315387
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -49,12 +101,16 @@ rec {
> [...]
> -        && final.parsed.kernel == platform.parsed.kernel;
> -      isCompatible = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
> +
> +      # 2023-06-17: `platform.canExecute` is deprecated in favor of `lib.systems.canExecute platform`
> +      canExecute        = canExecutePlaceholder final;
> +
> +      # 2023-06-17: `platform.emulatorAvailable` has been removed in favor of `lib.systems.emulatorAvailable platform`
> +      emulatorAvailable = emulatorAvailablePlaceholder final;

These were added by @sternenseemann here: https://github.com/NixOS/nixpkgs/pull/238331#pullrequestreview-1485078058 in commit 5d8e668d16f7ce7c32399007d3a49a27322ac3ed

They do need to be placeholders, because they are functions.  And Nix's definition of equality for functions is crackheaded.
