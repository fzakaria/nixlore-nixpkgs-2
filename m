From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Tue, 03 Oct 2023 12:32:53 +0000
Message-ID: <212930.rc1344025129@nixpkgs.nixlore.dev>
In-Reply-To: <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1344025129
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchbittorrent/default.nix b/pkgs/build-support/fetchbittorrent/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, postUnpack ? ""
> +}:
> +let
> +  afterSuccess = writeScript "kill.sh" ''
> +    ${postUnpack}
> +    # Flatten the directory, so that only the torrent contents are in $out, not
> +    # the folder name
> +    mv -v $downloadedDirectory/*/* $out

This doesn't work for dot files.

```suggestion
    shopt -s dotglob
    mv -v $downloadedDirectory/*/* $out
```

Haven't tested this.
