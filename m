From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: init at 0.6.1
Date: Mon, 24 May 2021 16:42:47 +0000
Message-ID: <122315.rc638113836@nixpkgs.nixlore.dev>
In-Reply-To: <122315.rc637570492@nixpkgs.nixlore.dev>
References: <122315@nixpkgs.nixlore.dev> <122315.rc637570492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122315#discussion_r638113836
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    export XDG_CONFIG_HOME=$(mktemp -d)
> +    ./scli --help > /dev/null # don't spam nix-build log
> +    test $? == 0
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m755 -D scli $out/bin/scli

fixed in https://github.com/NixOS/nixpkgs/commit/20bb6ae50695c4614492b16b62464fcc8eeb8107
