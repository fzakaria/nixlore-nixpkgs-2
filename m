From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: un-mark broken on darwin
Date: Tue, 16 Feb 2021 07:11:59 +0000
Message-ID: <113188.rc576592466@nixpkgs.nixlore.dev>
In-Reply-To: <113188.patch.0d57d3c8eacb@nixpkgs.nixlore.dev>
References: <113188@nixpkgs.nixlore.dev> <113188.patch.0d57d3c8eacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113188#discussion_r576592466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -21,10 +22,13 @@ mkDerivation rec {
>      sha256 = "0iddqfw951dw9xpl4w7310sl4z544507ppb12i8g4fzvlxfw2ifc";
>    };
>  
> -  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    substituteInPlace BambooTracker/BambooTracker.pro \
> -      --replace '# Temporary known-error downgrades here' 'CPP_WARNING_FLAGS += -Wno-missing-braces'
> -  '';
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

Please do not apply patches based on platforms to prevent bit rot.
