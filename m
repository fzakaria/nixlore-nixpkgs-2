From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: init at 2.23.0
Date: Sat, 27 May 2023 22:24:43 +0000
Message-ID: <234506.rc1208166525@nixpkgs.nixlore.dev>
In-Reply-To: <234506.rc1208159571@nixpkgs.nixlore.dev>
References: <234506@nixpkgs.nixlore.dev> <234506.rc1208159571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234506#discussion_r1208166525
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    };
> +
> +    vendorHash = "sha256-MR0ju2Nomb3j78Z+1YcJY+jPd40MZpuOTuQJM94AM8A=";
> +
> +    excludedPackages = [ "tools" ];
> +
> +    preBuild = ''
> +      cp -r ${frontend}/dist/* frontend/dist

Doesn't work unfortunately, the files in dist are picked up by go's embed, and it doesn't work with symlinks

https://github.com/golang/go/issues/44507
