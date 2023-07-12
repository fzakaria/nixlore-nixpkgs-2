From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 12 Jul 2023 14:35:15 +0000
Message-ID: <237439.rc1261276162@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1261276162
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/reference/src/line_index.rs b/pkgs/test/named-hierarchy/reference/src/line_index.rs
> @@ -0,0 +1,23 @@
> [...]
> +        for split in s.split_inclusive("\n") {
> +            index += split.len();
> +            newlines.push(index);
> +        }
> +        LineIndex { newlines }
> +    }
> +
> +    pub fn line(&self, index: usize) -> usize {

```suggestion
    /// Returns the line number on which the character at `char_index` is in the string that was given to [`LineIndex::new`]
    pub fn line(&self, index: usize) -> usize {
```

I don't really care what the doc message is, but was a bit confusing at first :)
