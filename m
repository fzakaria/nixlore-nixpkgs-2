From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konf: 0.3.0 -> 0.4.0
Date: Mon, 26 Sep 2022 08:19:47 +0000
Message-ID: <192918.rc979706352@nixpkgs.nixlore.dev>
In-Reply-To: <192918.patch.ec9354d03a86@nixpkgs.nixlore.dev>
References: <192918@nixpkgs.nixlore.dev> <192918.patch.ec9354d03a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192918#discussion_r979706352
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/konf/default.nix b/pkgs/development/tools/konf/default.nix
> @@ -1,22 +1,45 @@
> [...]
> +    "-X github.com/simontheleg/konf-go/cmd.gitversion=${version}"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    export HOME=$(mktemp -d)
> +    ln -s $out/bin/konf-go $out/bin/konf

As stated in the project's [README](https://github.com/SimonTheLeg/konf-go#13-building-from-source), `konf` should be handled by a shellwrapper.

> Please do not rename or alias this binary, it is not be called by the user directly. Instead alias the konf shellwrapper described in the next step!

The inclusion of the shellwrapper was a follow-up issue for my initial Nix package.
Unfortunately, I do not know how to package a shellwrapper yet.

The installation of the shell completion looks good to me though.
I guess that the shellwrapper can be installed in a similar way.
