From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 12 Jul 2023 14:14:41 +0000
Message-ID: <237439.rc1261247561@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1261247561
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/reference/src/main.rs b/pkgs/test/named-hierarchy/reference/src/main.rs
> @@ -0,0 +1,139 @@
> [...]
> +        match component {
> +            Component::CurDir => {}
> +            Component::ParentDir => {
> +                if !ascending {
> +                    bail!(
> +                        "File {:?} on line {:?} contains a path with an interleaved `..` segment: {:?}",
> +                        source, line, reference
> +                    );

```suggestion
                    bail!("File {source:?} on line {line:?} contains a path with an interleaved `..` segment: {reference:?}");
```
here too :)
