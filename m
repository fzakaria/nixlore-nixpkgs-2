From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: 1.5.4 -> 1.5.9
Date: Fri, 12 Nov 2021 10:44:23 +0000
Message-ID: <145039.rc748151509@nixpkgs.nixlore.dev>
In-Reply-To: <145039.patch.ce4cc9e40a36@nixpkgs.nixlore.dev>
References: <145039@nixpkgs.nixlore.dev> <145039.patch.ce4cc9e40a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145039#discussion_r748151509
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
> @@ -1,37 +1,56 @@
> [...]
> +  ]
> +  ++ optional stdenv.isDarwin "-Dglx=yes";
>  
>    NIX_CFLAGS_COMPILE = ''-DLIBGL_PATH="${getLib libGL}/lib"'';
>  
> -  doCheck = false; # needs X11
> +  # tests are running from version 1.5.9
> +  doCheck = true;

Isn't this true by default and therefore redundant?
