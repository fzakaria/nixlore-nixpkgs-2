From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuset: 1.5.8 -> 1.6
Date: Sat, 26 Dec 2020 18:57:17 +0000
Message-ID: <107512.rc549020448@nixpkgs.nixlore.dev>
In-Reply-To: <107512.rc548923979@nixpkgs.nixlore.dev>
References: <107512@nixpkgs.nixlore.dev> <107512.rc548923979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107512#discussion_r549020448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpuset/default.nix b/pkgs/os-specific/linux/cpuset/default.nix
> @@ -1,27 +1,42 @@
> [...]
> -  propagatedBuildInputs = [ ];
> +  propagatedBuildInputs = with pythonPackages; [
> +    configparser
> +    future
> +  ];
> +
> +  # https://github.com/lpechacek/cpuset/pull/36
> +  patches = fetchpatch {

Please use this style:

https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/pkgs/development/tools/phantomjs2/default.nix#L38
