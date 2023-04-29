From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: fix reproducibility
Date: Sat, 29 Apr 2023 13:17:09 +0000
Message-ID: <214454.rc1181077556@nixpkgs.nixlore.dev>
In-Reply-To: <214454.patch.ac35d7ea860d@nixpkgs.nixlore.dev>
References: <214454@nixpkgs.nixlore.dev> <214454.patch.ac35d7ea860d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214454#discussion_r1181077556
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -1,67 +1,169 @@
> [...]
>  /// Thus, we remove this hash, to replace it with our own determinstic copies of dependencies from hosted Git providers.
> -fn fixup_lockfile(mut lock: Map<String, Value>) -> anyhow::Result<Option<Map<String, Value>>> {
> -    if lock
> +fn fixup_lockfile(
> +    mut lock: Map<String, Value>,
> +    cache: &Option<HashMap<String, String>>,
> +) -> anyhow::Result<Option<Map<String, Value>>> {
> +    let mut fixed = false;

A comment on what achieve `fixed` would be helpful
