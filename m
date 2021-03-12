From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Use appropriate targetPlatform
Date: Fri, 12 Mar 2021 19:09:08 +0000
Message-ID: <115296.rc593388420@nixpkgs.nixlore.dev>
In-Reply-To: <115296.patch.663869026189@nixpkgs.nixlore.dev>
References: <115296@nixpkgs.nixlore.dev> <115296.patch.663869026189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115296#discussion_r593388420
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -187,7 +187,7 @@ let
>            addRubyLibPath() {
>              addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby
>              addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${ver.libDir}
> -            addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${ver.libDir}/${stdenv.targetPlatform.system}
> +            addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${ver.libDir}/${stdenv.hostPlatform.system}
>            }
>  
>            addEnvHooks "$hostOffset" addGemPath

Ah this is a good sign btw. I think it used to be `target` but was made `host` at some point. Regardless, it's good that everything agrees with host.
