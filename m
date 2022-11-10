From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Thu, 10 Nov 2022 21:01:20 +0000
Message-ID: <200470.rc1019609208@nixpkgs.nixlore.dev>
In-Reply-To: <200470.rc1019398252@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev> <200470.rc1019398252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#discussion_r1019609208
X-GitHub-Login: winterqt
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

Not true, `PartialEq` must be implemented to implement `Eq`:

```
can't compare `UrlOrString` with `UrlOrString`
the trait `std::cmp::PartialEq` is not implemented for `UrlOrString`
```
