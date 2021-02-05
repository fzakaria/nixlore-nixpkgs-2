From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.h3: 3.7.0 -> 3.7.1
Date: Fri, 05 Feb 2021 17:58:48 +0000
Message-ID: <111968.rc571149611@nixpkgs.nixlore.dev>
In-Reply-To: <111968.rc570725109@nixpkgs.nixlore.dev>
References: <111968@nixpkgs.nixlore.dev> <111968.rc570725109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111968#discussion_r571149611
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h3/default.nix b/pkgs/development/python-modules/h3/default.nix
> @@ -1,35 +1,37 @@
> [...]
> -    sha256 = "cd27fc8ecd9183f93934079b7c986401f499030ff2e2171eace9de462fab561d";
> +    sha256 = "16pa023rdrw5iylky0y1mycz8pkfdwchr531w7grpyn0n06ym5w0";
>    };
>  
> -  patches = [
> -    ./disable-custom-install.patch
> -    ./hardcode-h3-path.patch
> -  ];

Unfortunately, I don't think that this is the correct path forward for this fix then. We should not be allowing the Python version to compile its own when we have a package for it. IMO it's best to fix these patches (feel free to use `substitute` instead of patches.)
