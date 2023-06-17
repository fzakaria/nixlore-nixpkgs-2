From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ruby-modules: proper treatment to ruby modules of type git/url
Date: Sat, 17 Jun 2023 18:33:47 +0000
Message-ID: <237917.rc1233107318@nixpkgs.nixlore.dev>
In-Reply-To: <237917.patch.607706140350@nixpkgs.nixlore.dev>
References: <237917@nixpkgs.nixlore.dev> <237917.patch.607706140350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237917#discussion_r1233107318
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

`${basicEnv}/${ruby.gemPath}/gems/${basicEnv.name}`

IIUC this is meant to represent the install path of the gem, so that we can scan it for man pages. From your investigation, the issue arises because the install path of gem from a git source is different than the default. Would it be simpler to only make the conditional here directly?

Having to implicitly pass value down for every user of bundled-common (which is at least bundlerEnv) when only bundler-app needs it seems not ideal.

Are there other parts of ruby infrastructure that need/care about the gem's install_path? If so it might be worth having it be an attribute of the gem record representation.

I'm new to nix so take my 2c with a grain of salt
