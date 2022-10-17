From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Mon, 17 Oct 2022 18:14:47 +0000
Message-ID: <186112.rc997371490@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc986140447@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc986140447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r997371490
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +let
> +  columnar = fetchFromGitHub {
> +    owner = "manticoresoftware";
> +    repo = "columnar";
> +    rev = "b211815f";
> +    sha256 = "sha256-7oWqa1P1sGUkaTuMLWz36KhR42SjEWQo/4g+JKAsJOU=";
> +  };
> +  galera_branch = "5e7af6e5";

I'm using fetchurl so that I can fetch a zip of the galera sourcecode and place it in the location that their cmake files expect to find it (https://github.com/manticoresoftware/manticoresearch/blob/5.0.2/cmake/GetGALERA.cmake#L9).

Would it be better to use fetchFromGitHub to fetch a directory of the sourcecode, then `substituteInPlace` to set [GALERA_PLACE](https://github.com/manticoresoftware/manticoresearch/blob/348514c866092de6bc7d3c201a9960e0e462c3ba/cmake/GetGALERA.cmake#L46) from that?
