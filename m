From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Tue, 04 Jul 2023 14:18:50 +0000
Message-ID: <240419.rc1252089999@nixpkgs.nixlore.dev>
In-Reply-To: <240419.patch.fb9252fa480e@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev> <240419.patch.fb9252fa480e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#discussion_r1252089999
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/util.rs b/pkgs/build-support/node/fetch-npm-deps/src/util.rs
> @@ -0,0 +1,49 @@
> [...]
> +    }
> +
> +    Ok(request.body(())?.send()?.into_body())
> +}
> +
> +pub fn get_url_with_retry(url: &Url) -> anyhow::Result<Body> {
> +    // Retry up to 4 times, returning any valid result
> +    for _ in 0..4 {

Appropriate exp backoff here would be a good thing on the long run
