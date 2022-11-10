From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 07:53:19 +0000
Message-ID: <200475.rc1018753978@nixpkgs.nixlore.dev>
In-Reply-To: <200475.r1175220526@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev> <200475.r1175220526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#discussion_r1018753978
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -31,18 +31,36 @@ struct OldPackage {
>      dependencies: Option<HashMap<String, OldPackage>>,
>  }
> 
> -#[derive(Deserialize)]
> +#[derive(Debug, Deserialize, PartialEq, Eq)]

Nit: [Eq](https://doc.rust-lang.org/std/cmp/trait.Eq.html) implies (and extends) PartialEq, so PartialEq is redundant here.
