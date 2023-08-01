From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Ongoing removal of overuses of with
Date: Tue, 01 Aug 2023 03:04:58 +0000
Message-ID: <245981.rc1280064302@nixpkgs.nixlore.dev>
In-Reply-To: <245981.patch.62cd9c0b0be8@nixpkgs.nixlore.dev>
References: <245981@nixpkgs.nixlore.dev> <245981.patch.62cd9c0b0be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245981#discussion_r1280064302
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/binary-cache.nix b/nixos/tests/binary-cache.nix
> @@ -1,16 +1,14 @@
> [...]
> -  meta.maintainers = with maintainers; [ thomasjm ];
> +  meta.maintainers = with lib.maintainers; [ thomasjm ];
>  
>    nodes.machine =
>      { pkgs, ... }: {
>        imports = [ ../modules/installer/cd-dvd/channel.nix ];
> -      environment.systemPackages = with pkgs; [python3];
> -      system.extraDependencies = with pkgs; [hello.inputDerivation];

It seems unnecessary here, there should be no `package` that doesn't belong in `pkgs`

Besides, LGTM
