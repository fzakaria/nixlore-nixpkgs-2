From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Thu, 10 Nov 2022 17:01:17 +0000
Message-ID: <200470.rc1019398252@nixpkgs.nixlore.dev>
In-Reply-To: <200470.patch.6d154cd2744d@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev> <200470.patch.6d154cd2744d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#discussion_r1019398252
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
