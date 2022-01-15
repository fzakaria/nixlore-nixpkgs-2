From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Sat, 15 Jan 2022 05:40:11 +0000
Message-ID: <150618.rc785274437@nixpkgs.nixlore.dev>
In-Reply-To: <150618.patch.0c8c9e38daad@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev> <150618.patch.0c8c9e38daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#discussion_r785274437
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -1,39 +1,29 @@
> [...]
> -
>    nativeBuildInputs = [ meson ninja ];
>  
>    mesonFlags = [ "-Dgit_hash=release" ];
>  
>    doCheck = true;
>  
> +  patches = lib.optionals stdenv.isDarwin ./darwin-remove-net-test.patch;

Please refer this pull request in a comment.
