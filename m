From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Sat, 26 Aug 2023 00:11:13 +0000
Message-ID: <250885.rc1306239165@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306239165
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -0,0 +1,112 @@
> [...]
> +            structure::BASE_SUBPATH
> +        );
> +        return Ok(true);
> +    }
> +
> +    let nixpkgs = Nixpkgs::new(&nixpkgs_path, writer)?;
> +
> +    if writer.empty {

Detecting errors by checking whether this writer is empty is an elegant solution, but it may not be the most obvious one. Rather than coming up with a different solution you could probably make this more obvious with a more explicit name like `error_writer` and a comment explaining that this writer will only be empty if no errors were encountered while parsing `nixpkgs`.
