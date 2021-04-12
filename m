From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 08:59:44 +0000
Message-ID: <119132.rc611449635@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611200822@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611200822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611449635
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/js.nix b/pkgs/servers/mobilizon/js.nix
> @@ -0,0 +1,51 @@
> [...]
> +    # Tests cannot find the functions of the testing framework
> +    rm -r ./deps/mobilizon/tests
> +    yarn run build
> +
> +    runHook postBuild
> +  '';
> +
> +  nativeBuildInputs = [ ncurses imagemagick ];

`imagemagick` is actually used as a build tool, to convert some images assets. `ncurses` doesn't seem to be used, I can't remember why I put it here...
