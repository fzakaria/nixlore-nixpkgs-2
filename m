From: "amiryal" <amiryal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages/sass-embedded: init at 1.62.1
Date: Fri, 18 Oct 2024 07:22:17 +0000
Message-ID: <233655.rc1806004074@nixpkgs.nixlore.dev>
In-Reply-To: <233655.patch.39c3a17afdb2@nixpkgs.nixlore.dev>
References: <233655@nixpkgs.nixlore.dev> <233655.patch.39c3a17afdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233655#discussion_r1806004074
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -697,6 +697,16 @@ in
> [...]
> +  sass-embedded = _attrs: {
> +    dontBuild = false;
> +    # Skip sass_embedded step, replace exe path with nixpkgs' dart-sass-embedded
> +    postPatch = ''
> +      substituteInPlace ext/sass/Rakefile \
> +        --replace "'embedded.rb' => %w[sass_embedded] " "'embedded.rb'" \
> +        --replace "sass_embedded/dart-sass-embedded" "${dart-sass-embedded}/bin/dart-sass-embedded"
> +    '';

In later versions of the gem, these strings no longer appear. This PR really is stale and should be closed.
