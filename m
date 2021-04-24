From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 22:35:46 +0000
Message-ID: <119719.rc619718308@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.3860ea7bb073@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.3860ea7bb073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619718308
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/seafile-shared/default.nix b/pkgs/misc/seafile-shared/default.nix
> @@ -39,13 +39,12 @@ stdenv.mkDerivation rec {
>    ];
>  
>    configureFlags = [
> -    "--disable-server"
> -    "--disable-console"
>      "--with-python3"

I'd consider putting the enabling of server support behind a flag, as most users just running a client (also relying on seafile-shared) won't need that.
