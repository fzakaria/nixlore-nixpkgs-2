From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix pkgsStatic build
Date: Wed, 16 Jun 2021 07:35:14 +0000
Message-ID: <125476.rc652427403@nixpkgs.nixlore.dev>
In-Reply-To: <125476.patch.fc1c4bab77a0@nixpkgs.nixlore.dev>
References: <125476@nixpkgs.nixlore.dev> <125476.patch.fc1c4bab77a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125476#discussion_r652427403
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -78,7 +78,7 @@ stdenv.mkDerivation {
>      ++ lib.optionals withLibsecret [ pkg-config glib libsecret ];
>  
>    # required to support pthread_cancel()
> -  NIX_LDFLAGS = lib.optionalString (!stdenv.cc.isClang) "-lgcc_s"
> +  NIX_LDFLAGS = lib.optionalString (!stdenv.cc.isClang && !stdenv.hostPlatform.isMusl) "-lgcc_s"

I wonder if it wouldn't be better to do a positive check only for the platform that needs this flag (GCC + glibc?).
