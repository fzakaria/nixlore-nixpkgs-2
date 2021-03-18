From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Thu, 18 Mar 2021 16:35:06 +0000
Message-ID: <116758.rc597050755@nixpkgs.nixlore.dev>
In-Reply-To: <116758.patch.739df9658847@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev> <116758.patch.739df9658847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#discussion_r597050755
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,67 +1,106 @@
> [...]
> +    buildPhase = ''
> +      echo "Using repository ${maven-repository}"
> +      # We make sure to avoid installation since the maven repository is read-only now
> +      mvn -Dmaven.install.skip=true -Pdist --offline -Dmaven.repo.local=${maven-repository}
> +      mkdir ./dist
> +      tar -xzvf ./maven/jruby-dist/target/jruby-dist-*-bin.tar.gz --strip-components=1 -C ./dist
> +      cd ./dist
> +    '';

Kind of a bit of a waste to build the full tar distribution but according to JRuby's maintainer @headius, there's no interim accessible state as of now.
