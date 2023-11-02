From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Thu, 02 Nov 2023 16:45:17 +0000
Message-ID: <238331.rc1380457941@nixpkgs.nixlore.dev>
In-Reply-To: <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1380457941
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -49,12 +101,16 @@ rec {
> [...]
> +      # 2023-06-17: `platform.canExecute` is deprecated in favor of `lib.systems.canExecute platform`
> +      canExecute        = canExecutePlaceholder final;
> +
> +      # 2023-06-17: `platform.emulatorAvailable` has been removed in favor of `lib.systems.emulatorAvailable platform`
> +      emulatorAvailable = emulatorAvailablePlaceholder final;
> +
> +      # 2023-06-17: `platform.emulator` has been removed in favor of `lib.systems.emulator platform`
> +      emulator          = emulatorPlaceholder final;

This could just be `emulator final`.  This attrset is non-recursive, so there's no need for the placeholder bindings.
