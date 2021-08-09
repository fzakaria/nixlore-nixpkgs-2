From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Mon, 09 Aug 2021 20:38:09 +0000
Message-ID: <131262.rc685504217@nixpkgs.nixlore.dev>
In-Reply-To: <131262.rc685136592@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev> <131262.rc685136592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#discussion_r685504217
X-GitHub-Login: hqurve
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

Looking at it too, none that I could think of. (Perhaps its an artifact of when I was having issues trying to get it to build) Ill change it to just `$out`. 

Also, the reason to skip the tests, the [build instructions](https://github.com/georgewfraser/java-language-server#vim-with-vim-lsc)  say to skip them  and indeed, I was getting an error when I let them run. (Ill attempt to build it to show you the error)
