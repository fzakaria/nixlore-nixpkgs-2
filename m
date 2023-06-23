From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 23 Jun 2023 07:26:44 +0000
Message-ID: <212930.rc1239468706@nixpkgs.nixlore.dev>
In-Reply-To: <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1239468706
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchbittorrent/default.nix b/pkgs/build-support/fetchbittorrent/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +{ url
> +, name ?
> +  if (builtins.match urlRegexp url) == null then
> +    "bittorrent"
> +  else
> +    "bittorrent-" + builtins.head (builtins.match urlRegexp url)
> +, config ? {}
> +, sha256

```suggestion
, hash
```
