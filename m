From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 23 Jun 2023 07:49:51 +0000
Message-ID: <212930.rc1239489935@nixpkgs.nixlore.dev>
In-Reply-To: <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1239489935
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchbittorrent/default.nix b/pkgs/build-support/fetchbittorrent/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    # Flatten the directory, so that only the torrent contents are in $out, not
> +    # the folder name
> +    mv -v $downloadedDirectory/*/* $out
> +    rm -v -rf $downloadedDirectory
> +    unset downloadedDirectory
> +    ${postFetch}
> +    kill $PPID
> +  '';

```suggestion
  afterSuccess = writeScript "success.sh" ''
    touch $NIX_BUILD_TOP/success
    kill $PPID
  '';
```
