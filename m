From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 18:49:08 +0000
Message-ID: <118269.rc605874419@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.15204342ee1d@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.15204342ee1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605874419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/svnfs/default.nix b/pkgs/tools/filesystems/svnfs/default.nix
> @@ -1,14 +1,26 @@
> [...]
> -    url = "http://www.jmadden.eu/wp-content/uploads/svnfs/svnfs-0.4.tgz";
> +    url = "http://www.jmadden.eu/wp-content/uploads/svnfs/svnfs-${version}.tgz";
>      sha256 = "1lrzjr0812lrnkkwk60bws9k1hq2iibphm0nhqyv26axdsygkfky";
>    };
>  
> -  buildInputs = [automake autoconf subversion fuse apr perl];
> +  nativeBuildInputs = [autoreconfHook];
> +  buildInputs = [subversion fuse apr perl];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];
  buildInputs = [ subversion fuse apr perl ];
```
