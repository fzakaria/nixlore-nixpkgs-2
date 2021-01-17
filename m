From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sun, 17 Jan 2021 22:06:14 +0000
Message-ID: <99330.rc559245340@nixpkgs.nixlore.dev>
In-Reply-To: <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r559245340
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

I'm not 100% sure, but wouldn't be better to use java in PATH? That's the one usually used by your project, not sure if there will be some mismatches if we use different versions. In any case, I think it would be a good idea to use one jdk as fallback, in case there it no java in PATH, but why jdk15? Wouldn't be better `jdk`?
