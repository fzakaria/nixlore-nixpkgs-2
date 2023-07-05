From: "Animeshz" <Animeshz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ruby-modules: proper treatment to ruby modules of type git/url
Date: Wed, 05 Jul 2023 12:30:18 +0000
Message-ID: <237917.rc1253037438@nixpkgs.nixlore.dev>
In-Reply-To: <237917.rc1233107318@nixpkgs.nixlore.dev>
References: <237917@nixpkgs.nixlore.dev> <237917.rc1233107318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237917#discussion_r1253037438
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

Sorry for a really late reply, I've been messing around with wayland stuffs and didn't had a chance to get back here...

>
>  > Are there other parts of ruby infrastructure that need/care about the gem's install_path? If so it might be worth having it be an attribute of the gem record representation.  
>
> There might be edge case for git gem depending on another git gem, I haven't tested that, I'll let you know testing it tomorrow (since its midnight here) if there's any issue, tho there shouldn't be because only referenced gem's files should be searched for copying, not of its dependencies.  

Re to myself: No, it works alright. I've tested on gem depending on git, with a branch which depending on another gem on git.

Although if there's a need for regression let me know, cuz I'm not known of any unit test procedures in here.



> Do we need to know where it was downloaded or where was it installed (ie. the install_path)?
> Because we already inherit all the gems, would it be possible to use the basicEnv.name to look up the gem in the gems attribute set to find whether whether the source.type is either git or url? That way we only need to modify bundler-app.

@PuercoPop I guess we do have to pass them, as
- the [gems attribute](https://github.com/NixOS/nixpkgs/blob/5ef2d709661a985b9d211dd52f9e8d13a6502c9a/pkgs/development/ruby-modules/bundled-common/default.nix#L120) that's in `basicEnv.*` passthru,
- only contains [mapped gems derivations](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/bundled-common/default.nix#L52)
- that gets its value from [buildRubyGem](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/bundled-common/default.nix#L98)
- which translate to buildRubyGem defined [here](https://github.com/NixOS/nixpkgs/blob/8b1253715d80e224908e29a53014b9323933abf7/pkgs/top-level/all-packages.nix#L17666)
- and basically does not let any [passthru](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem/default.nix#L249) of gemset source go on into basicEnv, that means we can't inspect the `gemset.nix` file contents from bundler-app/default.nix directly.

So there's no way to know about if the source was from path, git, url, or a gem.

CC: @marsam 

let me know if there's still anything left to do :)
