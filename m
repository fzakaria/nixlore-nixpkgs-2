From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: enable darwin
Date: Mon, 08 Mar 2021 08:01:45 +0000
Message-ID: <115319.rc589231004@nixpkgs.nixlore.dev>
In-Reply-To: <115319.rc589096186@nixpkgs.nixlore.dev>
References: <115319@nixpkgs.nixlore.dev> <115319.rc589096186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115319#discussion_r589231004
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bindfs/default.nix b/pkgs/tools/filesystems/bindfs/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ fuse ];
> +  buildInputs = [ (if stdenv.isDarwin then osxfuse else fuse) ];

Should Nix indentation depend on the length of identifiers? I'm fine with either 😄.
