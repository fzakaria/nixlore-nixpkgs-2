From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.datafusion: init at 0.4.0
Date: Fri, 31 Dec 2021 00:13:39 +0000
Message-ID: <152763.rc776896191@nixpkgs.nixlore.dev>
In-Reply-To: <152763.rc776894443@nixpkgs.nixlore.dev>
References: <152763@nixpkgs.nixlore.dev> <152763.rc776894443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152763#discussion_r776896191
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -213,6 +214,12 @@ stdenv.mkDerivation rec {
>        ];
>      in
>      lib.optionalString doInstallCheck "-${builtins.concatStringsSep ":" filteredTests}";
> +
> +  preInstallCheck = ''
> +    export HOME
> +    HOME="$(mktemp -d)"

I'll remove this.
