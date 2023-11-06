From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Mon, 06 Nov 2023 15:59:19 +0000
Message-ID: <238331.rc1383568399@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1383157050@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1383157050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1383568399
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -1,9 +1,87 @@
> [...]
> +  # - https://github.com/NixOS/nix/issues/3371
> +  # - https://code.tvl.fyi/about/tvix/docs/value-pointer-equality.md
> +  canExecutePlaceholder        = _: throw "2023-06-17: `platform.canExecute` has been removed in favor of `lib.systems.canExecute platform`";
> +  emulatorAvailablePlaceholder = _: throw "2023-06-17: `platform.emulatorAvailable` has been removed in favor of `lib.systems.emulatorAvailable platform`";
> +  emulatorPlaceholder          = _: throw "2023-06-17: `platform.emulator` has been removed in favor of `lib.systems.emulator platform`";
> +  */
> +
> +  isCompatiblePlaceholder      = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";

I tried to review too quickly, and I jumped to a wrong conclusion here based on the title and earlier discussion, but not enough reading.
