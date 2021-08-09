From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Mon, 09 Aug 2021 12:08:45 +0000
Message-ID: <131262.rc685136592@nixpkgs.nixlore.dev>
In-Reply-To: <131262.patch.2335fff33bf3@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev> <131262.patch.2335fff33bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#discussion_r685136592
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    name = "java-language-server-${version}-maven-deps";
> +    inherit src;
> +    buildInputs = [ maven ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      mvn package -Dmaven.repo.local=$out/.m2 -DskipTests

This is slightly different from the example at https://nixos.org/manual/nixpkgs/unstable/#double-invocation - any reason to use `$out/.m2` rather than just `$out`?
