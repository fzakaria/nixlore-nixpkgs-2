From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 22 Oct 2023 07:56:10 +0000
Message-ID: <238331.rc1367857140@nixpkgs.nixlore.dev>
In-Reply-To: <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1367857140
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -49,12 +102,17 @@ rec {
> [...]
> +      # 2023-06-17: `platform.canExecute` is deprecated in favor of `lib.systems.canExecute platform`
> +      canExecute        = canExecutePlaceholder final;
> +
> +      # 2023-06-17: `platform.emulatorAvailable` has been removed in favor of `lib.systems.emulatorAvailable platform`
> +      emulatorAvailable = emulatorAvailablePlaceholder final;
> +
> +      # 2023-06-17: `platform.emulator` has been removed in favor of `lib.systems.emulator platform`
> +      emulator          = emulatorPlaceholder final;

Won't this be overridden by the definition of `emulator` below?  (and likewise for `emulatorAvailable`)
