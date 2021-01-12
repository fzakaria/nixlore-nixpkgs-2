From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Tue, 12 Jan 2021 01:42:08 +0000
Message-ID: <109064.rc555456366@nixpkgs.nixlore.dev>
In-Reply-To: <109064.patch.d33cb80508f6@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.patch.d33cb80508f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r555456366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abuse/default.nix b/pkgs/games/abuse/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchurl {
> +    url    = "http://abuse.zoy.org/raw-attachment/wiki/download/${pname}-${version}.tar.gz";
> +    sha256 = "0104db5fd2695c9518583783f7aaa7e5c0355e27c5a803840a05aef97f9d3488";
> +  };
> +
> +  configureFlags = [ "--with-x" "--with-assetdir=$(out)/orig" "--enable-debug" ];
> +  # The "--enable-debug" is to work around a segfault on start,
> +  # see https://bugs.archlinux.org/task/52915.

```suggestion
  configureFlags = [
    "--with-x"
    "--with-assetdir=$(out)/orig"
    # The "--enable-debug" is to work around a segfault on start, see https://bugs.archlinux.org/task/52915.
    "--enable-debug"
  ];
```
