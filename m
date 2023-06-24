From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ruby-modules: proper treatment to ruby modules of type git/url
Date: Sat, 24 Jun 2023 04:46:58 +0000
Message-ID: <237917.rc1240597133@nixpkgs.nixlore.dev>
In-Reply-To: <237917.rc1233107318@nixpkgs.nixlore.dev>
References: <237917@nixpkgs.nixlore.dev> <237917.rc1233107318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237917#discussion_r1240597133
X-GitHub-Login: PuercoPop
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

> I didn't understood this, can you please clarify the statement 

Not sure if this is the right terminology in nix, but by inhering we are adding more variables/entries for every user of bundled-common. That is  I mean that we are adding variables to the scope of both bundler-env and bundler-app when only bundler-app needs it. Because the relationship is implicit it is less clear why is the value being inherited.

> if so I didn't find any other suitable option to check if the package was coming from git/url

Do we need to know where it was downloaded or where was it installed (ie. the install_path)?
Because we already inherit all the gems, would it be possible to use the basicEnv.name to look up the gem in the gems attribute set to find whether whether the source.type is either git or url? That way we only need to modify bundler-app. 

I am fairly new to nix so I don't know how to test the changes locally. Apologies for not accompanying the suggestions with working code.

That said, the current solution works and fixes a bug.
