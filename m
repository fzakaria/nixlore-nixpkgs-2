From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Wed, 19 Jul 2023 15:50:45 +0000
Message-ID: <243242.rc1268279481@nixpkgs.nixlore.dev>
In-Reply-To: <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1268279481
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -527,12 +517,9 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dman=true"
>  
>      "-Defi=${lib.boolToString withEfi}"
> -    "-Dgnu-efi=${lib.boolToString withEfi}"
> +    "-Dbootloader=${lib.boolToString withEfi}"

Shouldn't we add a separate `withBootloader` flag + `assert withBootloader -> withEfi`? The qemu-vm module has made me scared of implicit dependencies.
