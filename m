From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 18 Jan 2021 15:15:00 +0000
Message-ID: <99330.rc559634721@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc559245340@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc559245340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r559634721
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      #     This can be overidden by specifying -configuration to the wrapper.
> +      #   -data:
> +      #     The application stores runtime data here. We set this to <cache-dir>/$PWD
> +      #     so that projects don't collide with each other.
> +      #     This can be overidden by specifying -configuration to the wrapper.
> +      #
> +      # Java options, such as -Xms and Xmx can be specified by setting JAVA_OPTS.
> +      makeWrapper ${jdk15}/bin/java $out/bin/jdt-language-server \

> Do we usually package applications like this in nixpkgs? Is there an example you can point me to? Does jdk always track the latest version? If so, I would agree that it makes sense to use that. @fzakaria suggested to switch to a specific version though above.

I think that the general approach here is to use `jdk` in `default.nix` and to point to a specific jdk version in `all-packages.nix`

I asked the same question here:
https://discourse.nixos.org/t/package-version-arguments-vs-generic-package-arguments/9071
this PR introduced that pattern: https://github.com/NixOS/nixpkgs/pull/89731

And here you can see the changes I did for clojure, since it needs to use jdk11:
https://github.com/NixOS/nixpkgs/pull/106462/files
