From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: enable darwin
Date: Sun, 07 Mar 2021 22:11:00 +0000
Message-ID: <115319.rc589096186@nixpkgs.nixlore.dev>
In-Reply-To: <115319.patch.7c3f2c0ed6f8@nixpkgs.nixlore.dev>
References: <115319@nixpkgs.nixlore.dev> <115319.patch.7c3f2c0ed6f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115319#discussion_r589096186
X-GitHub-Login: lovesegfault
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

I would appreciate it if this was reformatted as such:
```
buildInputs = if stdenv.isDarwin
              then [ osxfuse ]
              else [ fuse ];
```
