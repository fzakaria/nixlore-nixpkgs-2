From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konf: 0.3.0 -> 0.4.0
Date: Mon, 26 Sep 2022 12:48:05 +0000
Message-ID: <192918.rc979990670@nixpkgs.nixlore.dev>
In-Reply-To: <192918.rc979706352@nixpkgs.nixlore.dev>
References: <192918@nixpkgs.nixlore.dev> <192918.rc979706352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192918#discussion_r979990670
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

If I have enough time, I will try to address this issue this week.
