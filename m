From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Tue, 16 Aug 2022 20:23:39 +0000
Message-ID: <186975.rc947218228@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r947218228
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -541,6 +550,7 @@ rec {
>            pure = writeText "${baseName}-config.json" (builtins.toJSON {
>              inherit created config;
>              architecture = defaultArch;
> +            variant = defaultVariant;

Why isn't this `inherit variant`?
