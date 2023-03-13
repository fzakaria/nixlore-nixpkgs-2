From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv2: 1.18.2 -> 1.18.10
Date: Mon, 13 Mar 2023 22:52:59 +0000
Message-ID: <220902.rc1134695700@nixpkgs.nixlore.dev>
In-Reply-To: <220902.rc1134668709@nixpkgs.nixlore.dev>
References: <220902@nixpkgs.nixlore.dev> <220902.rc1134668709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220902#discussion_r1134695700
X-GitHub-Login: trofi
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

Good point. At least `bin/lv2specgen.py` gets installed into $out (and also gets ran by the builder).
