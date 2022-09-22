From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: 1.9.0 -> 2.0.0 | dgilman fork
Date: Thu, 22 Sep 2022 01:54:45 +0000
Message-ID: <191144.rc977115878@nixpkgs.nixlore.dev>
In-Reply-To: <191144.patch.b573215001b5@nixpkgs.nixlore.dev>
References: <191144@nixpkgs.nixlore.dev> <191144.patch.b573215001b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191144#discussion_r977115878
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,56 +1,33 @@
> [...]
>    configurePhase = ''
>      runHook preConfigure
> -    cd mp4v2
> -    ./configure
> 
> -    cd ../faad2
> -    ./configure
> +    mkdir build

cmake on `nativeBuildInputs` automatically sets this phase. Remove it.
