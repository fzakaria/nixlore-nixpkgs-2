From: "Animeshz" <Animeshz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ruby-modules: proper treatment to ruby modules of type git/url
Date: Sat, 17 Jun 2023 18:47:35 +0000
Message-ID: <237917.rc1233108797@nixpkgs.nixlore.dev>
In-Reply-To: <237917.rc1233107318@nixpkgs.nixlore.dev>
References: <237917@nixpkgs.nixlore.dev> <237917.rc1233107318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237917#discussion_r1233108797
X-GitHub-Login: Animeshz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
> @@ -68,7 +68,10 @@ in
>      ${lib.optionalString installManpages ''
>      for section in {1..9}; do
>        mandir="$out/share/man/man$section"
> -      find -L ${basicEnv}/${ruby.gemPath}/gems/${basicEnv.name} \( -wholename "*/man/*.$section" -o -wholename "*/man/man$section/*.$section" \) -print -execdir mkdir -p $mandir \; -execdir cp '{}' $mandir \;
> +
> +      # See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem/default.nix#L184-L200
> +      # See: https://github.com/rubygems/rubygems/blob/7a7b234721c375874b7e22b1c5b14925b943f04e/bundler/lib/bundler.rb#L285-L291
> +      find -L ${basicEnv}/${ruby.gemPath}/${lib.optionalString (basicEnv.gemType == "git" || basicEnv.gemType == "url") "bundler/"}gems/${basicEnv.name} \( -wholename "*/man/*.$section" -o -wholename "*/man/man$section/*.$section" \) -print -execdir mkdir -p $mandir \; -execdir cp '{}' $mandir \;

> because the install path of gem from a git source is different than the default

For whatever the bundler is invoked the `bundler/` is prefixed, in this case nix delegates bundler for things coming from `:url` and `:git` on Gemfile.

> Having to implicitly pass value down for every user of bundled-common (which is at least bundlerEnv) when only bundler-app needs it seems not ideal.

I didn't understood this, can you please clarify the statement :eyes:

From a blind guess, you're talking about propagating `gems.${pname}.gemType`, if so I didn't find any other suitable option to check if the package was coming from git/url. If you think this can be improved be sure to leave a comment!

> Are there other parts of ruby infrastructure that need/care about the gem's install_path? If so it might be worth having it be an attribute of the gem record representation.

There might be edge case for git gem depending on another git gem, I haven't tested that, I'll let you know testing it tomorrow (since its midnight here) if there's any issue, tho there shouldn't be because only referenced gem's files should be searched for copying, not of its dependencies.
