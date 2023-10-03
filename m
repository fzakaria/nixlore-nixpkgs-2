From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Tue, 03 Oct 2023 12:29:14 +0000
Message-ID: <212930.rc1344020625@nixpkgs.nixlore.dev>
In-Reply-To: <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1344020625
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchbittorrent/default.nix b/pkgs/build-support/fetchbittorrent/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, hash
> +, backend ? "transmission"
> +, recursiveHash ? true
> +, postFetch ? ""
> +, postUnpack ? ""
> +}:
> +let
> +  afterSuccess = writeScript "kill.sh" ''

```suggestion
  afterSuccess = writeScript "fetch-bittorrent-done.sh" ''
```
