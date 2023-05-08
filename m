From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Mon, 08 May 2023 00:15:05 +0000
Message-ID: <229030.rc1186938780@nixpkgs.nixlore.dev>
In-Reply-To: <229030@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1186938780
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/binary-cache.nix b/nixos/tests/binary-cache.nix
> @@ -1,16 +1,14 @@
> [...]
>  
>    nodes.machine =
>      { pkgs, ... }: {
>        imports = [ ../modules/installer/cd-dvd/channel.nix ];
> -      environment.systemPackages = with pkgs; [python3];
> -      system.extraDependencies = with pkgs; [hello.inputDerivation];
> +      environment.systemPackages = [ pkgs.python3 ];
> +      system.extraDependencies = [ pkgs.hello.inputDerivation ];

Having to qualify individual list elements does not look like an improvement to me.
