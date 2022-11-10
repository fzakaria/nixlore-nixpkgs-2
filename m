From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 08:15:44 +0000
Message-ID: <200475.rc1018772519@nixpkgs.nixlore.dev>
In-Reply-To: <200475.r1175220526@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev> <200475.r1175220526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#discussion_r1018772519
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -44,6 +46,10 @@ fn to_new_packages(
>      let mut new = HashMap::new();
>  
>      for (name, mut package) in old_packages {
> +        if package.bundled {
> +            continue;
> +        }

Could you add some way to understand why packages should be skipped when bundled, such as via a self-documenting helper method or a comment?
