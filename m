From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Fri, 11 Nov 2022 02:02:55 +0000
Message-ID: <200470.rc1019766320@nixpkgs.nixlore.dev>
In-Reply-To: <200470.rc1019399224@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev> <200470.rc1019399224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#discussion_r1019766320
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -35,10 +35,29 @@ struct OldPackage {
> [...]
> -    resolved: Option<Url>,
> +    resolved: Option<UrlOrString>,
>      integrity: Option<String>,
>  }
> 
> +#[derive(Debug, Deserialize, PartialEq, Eq)]
> +#[serde(untagged)]
> +enum UrlOrString {

Not sure on this one. I'm talking about URLs like `github:NixOS/nixpkgs` here, which technically *are* valid URLs, but... not.

Maybe yours is best, hm.
