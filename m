From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: use default jdk
Date: Tue, 23 Feb 2021 08:16:52 +0000
Message-ID: <114072.rc580838646@nixpkgs.nixlore.dev>
In-Reply-To: <114072.patch.ed5b9cce76c4@nixpkgs.nixlore.dev>
References: <114072@nixpkgs.nixlore.dev> <114072.patch.ed5b9cce76c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114072#discussion_r580838646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/maven-hello/default.nix b/pkgs/development/java-modules/maven-hello/default.nix
> @@ -31,6 +31,11 @@ in rec {
>      mavenDeps = [];
>      sha512 = "3kv5z1i02wfb0l5x3phbsk3qb3wky05sqn4v3y4cx56slqfp9z8j76vnh8v45ydgskwl2vs9xjx6ai8991mzb5ikvl3vdgmrj1j17p2";
>      version = "1.0";
> +    mavenbuild = mavenbuild.override {
> +      maven = pkgs.maven.override {
> +        jdk = pkgs.jdk8;

This shouldn't use pkgs as input.
