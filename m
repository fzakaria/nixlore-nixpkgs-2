From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docopts: init at 0.6.3-rc2
Date: Mon, 21 Dec 2020 20:44:41 +0000
Message-ID: <106917.rc546920860@nixpkgs.nixlore.dev>
In-Reply-To: <106917.rc546552498@nixpkgs.nixlore.dev>
References: <106917@nixpkgs.nixlore.dev> <106917.rc546552498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106917#discussion_r546920860
X-GitHub-Login: con-f-use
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

In this case it is meant to be included in other shell scripts, so the `.sh` is sensible, actually. That's how most distributions package it.

See:

![image](https://user-images.githubusercontent.com/11145016/102820824-33706b80-43d6-11eb-858a-711cc464206d.png)

Source: https://github.com/docopt/docopts/blob/master/docs/README.md#doctopssh-bash-library-helper
