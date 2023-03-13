From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv2: 1.18.2 -> 1.18.10
Date: Mon, 13 Mar 2023 22:13:30 +0000
Message-ID: <220902.rc1134668709@nixpkgs.nixlore.dev>
In-Reply-To: <220902.patch.6d96f0b9b948@nixpkgs.nixlore.dev>
References: <220902@nixpkgs.nixlore.dev> <220902.patch.6d96f0b9b948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220902#discussion_r1134668709
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -1,45 +1,73 @@
> [...]
>  
> -  wafConfigureFlags = [
> -    "--includedir=${placeholder "dev"}/include"
> -    "--bindir=${placeholder "dev"}/bin"
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    "--lv2dir=${placeholder "out"}/lib/lv2"
> +  postPatch = ''
> +    patchShebangs .

It is generally not a good idea to patch shebangs in everything since that will prevent scripts that will be installed to be patched with host paths by `patchShebangsAuto` hook.
