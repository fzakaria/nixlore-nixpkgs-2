From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] httpx: init at 0.43.3
Date: Mon, 25 Sep 2023 06:57:09 +0000
Message-ID: <257088.rc1335460437@nixpkgs.nixlore.dev>
In-Reply-To: <257088.rc1335176869@nixpkgs.nixlore.dev>
References: <257088@nixpkgs.nixlore.dev> <257088.rc1335176869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257088#discussion_r1335460437
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svchttpx/package.nix b/pkgs/by-name/sv/svchttpx/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +in
> +mavenJdk17.buildMavenPackage rec {
> +  pname = "svchttpx";
> +  version = "8e4e52708d96282b42aed6f0381000476a5486d4";
> +
> +  src = fetchFromGitHub {
> +    owner = "ghostbuster91";

> Why do you have to do this it's not clear?

Not sure how much you know about graalvm native image. TLDR it compiles your java application into an executable binary. The binary is compiled together with a small jvm (substrate-vm) that is stripped from a lot of things like e.g. JIT. Code optimization happens AOT. 

A lot of java libraries rely on reflection that is a purely runtime mechanism. In order to producer final binary the compiler needs to resolve all reflection calls during the compile time. This is a tricky task and a lot of different techniques are used to get the best results. 

Now, I am not an expert on this, but my understanding is that the metadata in our case is just combined analysis of reflection calls of popular libraries in jvm ecosystem like e.g. gson. 

So without that data the reflection substitution might not be fully correct which is exactly the case in here, as if you remove the metadata definition from the pom.xml the build will fail. 

> You can also patch the source via Nix without pulling from a fork which is pretty common in Nix since a lot of software needs to be modified to work in nixpkgs.

:) I was afraid that you would say that. I guess this is what I will do. Should I use `sed` to modify `pom.xml` or do you know any better alternative? I was looking at `xq` but it does not seem to support modifications.
