From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docopts: init at 0.6.3-rc2
Date: Mon, 21 Dec 2020 07:40:46 +0000
Message-ID: <106917.rc546552498@nixpkgs.nixlore.dev>
In-Reply-To: <106917.patch.b5d9be6aa2cc@nixpkgs.nixlore.dev>
References: <106917@nixpkgs.nixlore.dev> <106917.patch.b5d9be6aa2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106917#discussion_r546552498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/docopts/default.nix b/pkgs/development/tools/misc/docopts/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  goPackagePath = "github.com/docopt/${pname}";
> +
> +  goDeps = ./deps.nix;
> +
> +  subPackages = [ "./" ];
> +
> +  postInstall = ''
> +    install -D -m 755 ./go/src/$goPackagePath/docopts.sh $out/bin/docopts.sh

Scripts under bin/ should not end with the file extension.
