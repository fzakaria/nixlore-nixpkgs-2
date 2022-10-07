From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: move towards 3.1
Date: Fri, 07 Oct 2022 10:02:05 +0000
Message-ID: <192860.rc989917836@nixpkgs.nixlore.dev>
In-Reply-To: <192860.rc979450449@nixpkgs.nixlore.dev>
References: <192860@nixpkgs.nixlore.dev> <192860.rc979450449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192860#discussion_r989917836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4855,7 +4855,13 @@ with pkgs;
> [...]
>    };
>  
> -  asciidoctor = callPackage ../tools/typesetting/asciidoctor { };
> +  asciidoctor = callPackage ../tools/typesetting/asciidoctor {
> +    bundlerApp = bundlerApp.override {
> +      # there is no particular reason to pick 3.1 specifically,
> +      # but we don't want to be stuck on the currently-default 2.7:
> +      ruby = ruby_3_1;

> TBH I still prefer to keep PR's smaller in scope, if not for technical reasons

which means more PRs and more notifications.
