From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 12 Jul 2023 17:23:56 +0000
Message-ID: <237439.rc1261489587@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1261276162@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1261276162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1261489587
X-GitHub-Login: infinisil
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

I guess it wouldn't hurt to have a check for that, but assuming `line` is only called with indices valid in the original `String`, it shouldn't be a problem yeah
