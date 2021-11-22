From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Mon, 22 Nov 2021 18:36:18 +0000
Message-ID: <138368.rc754540833@nixpkgs.nixlore.dev>
In-Reply-To: <138368.rc754250110@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev> <138368.rc754250110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#discussion_r754540833
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -134,19 +129,17 @@ let
>          '';
>  
>          configureFlags = ["--enable-shared" "--enable-pthread" "--with-soname=ruby-${version}"]
> -          ++ op useRailsExpress "--with-baseruby=${baseruby}/bin/ruby"
> +          ++ op useBaseRuby "--with-baseruby=${baseRuby}/bin/ruby"

that is kind of out of scope here but I added a commit for it - am a bit wary of the new `disable` and `without` flags now but it still seems to work so *shrug* o:
