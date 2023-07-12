From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 12 Jul 2023 09:58:37 +0000
Message-ID: <237439.rc1260931736@nixpkgs.nixlore.dev>
In-Reply-To: <237439.r1525974690@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.r1525974690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1260931736
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/reference/src/main.rs b/pkgs/test/named-hierarchy/reference/src/main.rs
> @@ -0,0 +1,146 @@
> [...]
> +        }
> +        let text = node.text().to_string();
> +        let line = line_index.line(node.text_range().start().into());
> +
> +        // Filters out ./foo/${bar}/baz
> +        if node.children().count() != 0 {
> +            bail!(
> +                "File {:?} on line {:?} contains a path with a subexpressions, which we cannot check: {}", file, line, text);

```suggestion
            bail!(
                "File {file:?} on line {line:?} contains a path with a subexpressions, which we cannot check: {text}");
```
