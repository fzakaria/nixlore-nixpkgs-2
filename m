From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docopts: init at 0.6.3-rc2
Date: Sun, 20 Dec 2020 14:50:00 +0000
Message-ID: <106917.rc546386953@nixpkgs.nixlore.dev>
In-Reply-To: <106917.rc546378379@nixpkgs.nixlore.dev>
References: <106917@nixpkgs.nixlore.dev> <106917.rc546378379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106917#discussion_r546386953
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/docopts/default.nix b/pkgs/development/tools/misc/docopts/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  goPackagePath = "github.com/docopt/${pname}";
> +
> +  goDeps = ./deps.nix;
> +
> +  postInstall = ''
> +    install -D -m 755 ./go/src/$goPackagePath/docopts.sh $out/bin/docopts.sh
> +    rm $out/bin/json_t

Done.

Btw. you suggestion just gave me _'cannot find package "github.com/docopt/docopts/docopts"'_ for both `docopt` and `docopts`, so I used ` subPackages = [ "./" ];`.
