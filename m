From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Tue, 23 Nov 2021 11:49:21 +0000
Message-ID: <138368.rc755048100@nixpkgs.nixlore.dev>
In-Reply-To: <138368.rc754250110@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev> <138368.rc754250110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#discussion_r755048100
X-GitHub-Login: alyssais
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

I'm sorry, I misread the diff here and thought you were adding a line where none had been before, not just changing an option that already exists.  You're right that it's out of scope.  Feel free to undo the change, or keep it in, as you prefer.
