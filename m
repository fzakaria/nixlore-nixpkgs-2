From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 07:33:41 +0000
Message-ID: <186975.rc947550239@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc947218228@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc947218228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r947550239
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -541,6 +550,7 @@ rec {
>            pure = writeText "${baseName}-config.json" (builtins.toJSON {
>              inherit created config;
>              architecture = defaultArch;
> +            variant = defaultVariant;

Why not, but I don't think I can do this without giving the user the ability to set its own CPU variant in the `buildImage` function :man_shrugging:
