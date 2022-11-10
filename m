From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 08:54:45 +0000
Message-ID: <200475.rc1018809797@nixpkgs.nixlore.dev>
In-Reply-To: <200475.r1175220526@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev> <200475.r1175220526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#discussion_r1018809797
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -35,10 +35,29 @@ struct OldPackage {
> [...]
> +}
> +
> +impl From<String> for UrlOrString {
> +    fn from(s: String) -> UrlOrString {
> +        UrlOrString::String(s)
> +    }
> +}
> +

Nit: Are these `From` implementations necessary? In the code, it seems like `::from` is called only when we already know that it's transforming a `Url` to a `UrlOrString`, and I feel like doing so explicitly reads clearer in that case.
