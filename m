From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Sat, 17 Oct 2020 08:20:43 +0000
Message-ID: <100660.rc506882692@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r510968163@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r510968163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506882692
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,298 @@
> [...]
> +
> +  src = lib.cleanSourceWith {
> +    filter = lib.cleanSourceFilter;
> +    src = lib.cleanSourceWith {
> +      filter = path: type:
> +        !(lib.pathIsDirectory (path) && baseNameOf (toString (path))
> +          == "target");
> +      src = ./.; # or fetchFromGitHub, cleanSourceWith, etc

This example should use `fetchFromGitHub` as the docs _first_ document how to add packages to Nixpkgs. The advanced users who will need this method for project's development will get along by knowing they should replace this with `./.`
