From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: fix reproducibility
Date: Sat, 29 Apr 2023 21:29:39 +0000
Message-ID: <214454.rc1181130677@nixpkgs.nixlore.dev>
In-Reply-To: <214454.rc1181078289@nixpkgs.nixlore.dev>
References: <214454@nixpkgs.nixlore.dev> <214454.rc1181078289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214454#discussion_r1181130677
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -1,67 +1,169 @@
> [...]
> +) {
> +    for dep in dependencies.values_mut() {
> +        if let Some(Value::String(resolved)) = dep
> +            .as_object()
> +            .expect("v1 dep must be object")
> +            .get("resolved")
> +        {
> +            if let Some(Value::String(integrity)) = dep

You'll have to take that up with rustfmt. They decided the `{` should go on its own line when the conditional is already multiple lines
