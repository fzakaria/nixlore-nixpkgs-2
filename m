From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 12 Jul 2023 09:55:42 +0000
Message-ID: <237439.rc1260928257@nixpkgs.nixlore.dev>
In-Reply-To: <237439.r1525974690@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.r1525974690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1260928257
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/reference/src/main.rs b/pkgs/test/named-hierarchy/reference/src/main.rs
> @@ -0,0 +1,146 @@
> [...]
> +            Component::Normal(segment) => {
> +                ascending = false;
> +                rel_to_root = rel_to_root.join(segment);
> +                if !rel_to_root.exists() {
> +                    bail!(
> +                        "File {:?} on line {:?} refers to non-existent path: {:?}",
> +                        source, line, reference
> +                    );

```suggestion
                    bail!(
                        "File {source:?} on line {line:?} refers to non-existent path: {reference:?}"
                    );
```
