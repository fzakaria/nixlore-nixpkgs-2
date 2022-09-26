From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konf: 0.3.0 -> 0.4.0
Date: Mon, 26 Sep 2022 12:24:39 +0000
Message-ID: <192918.rc979962117@nixpkgs.nixlore.dev>
In-Reply-To: <192918.rc979706352@nixpkgs.nixlore.dev>
References: <192918@nixpkgs.nixlore.dev> <192918.rc979706352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192918#discussion_r979962117
X-GitHub-Login: superherointj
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

Thanks for your comment. I was lacking context on this `shellwrapper` issue. As I'm not an user of application. I guess it is better for me to close issue and leave it to someone with more context of issue.
