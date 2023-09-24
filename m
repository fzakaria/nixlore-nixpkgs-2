From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] httpx: init at 0.43.3
Date: Sun, 24 Sep 2023 13:16:16 +0000
Message-ID: <257088.rc1335176869@nixpkgs.nixlore.dev>
In-Reply-To: <257088@nixpkgs.nixlore.dev>
References: <257088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257088#discussion_r1335176869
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

for now I had to set it to my fork in order to make it work. 
Here are the changes: https://github.com/servicex-sh/httpx/compare/master...ghostbuster91:httpx:master

so basically I downloaded graalvm-reachability-metadata and modified pom to use it instead of downloading a particular version from the web. 

Now, I think that it is rather inconvenient to do it like that and I wouldn't like to propose such changes to upstream httpx package.
