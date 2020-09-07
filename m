From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Uptade pytest-timeout and x265 derivations
Date: Mon, 07 Sep 2020 17:30:59 +0000
Message-ID: <97344.rc484530433@nixpkgs.nixlore.dev>
In-Reply-To: <97344.patch.64b54561ad75@nixpkgs.nixlore.dev>
References: <97344@nixpkgs.nixlore.dev> <97344.patch.64b54561ad75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97344#discussion_r484530433
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -23,27 +23,18 @@ let
> [...]
> -      "https://get.videolan.org/x265/x265_${version}.tar.gz"
> -      "ftp://ftp.videolan.org/pub/videolan/x265/x265_${version}.tar.gz"
> -    ];
> -    sha256 = "0fqkhfhr22gzavxn60cpnj3agwdf5afivszxf3haj5k1sny7jk9n";
> +  src = fetchFromGitHub {
> +    owner  = "videolan";
> +    repo   = "x265";
> +    rev    = "${version}";

```suggestion
    rev    = version;
```
