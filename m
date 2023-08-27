From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Sun, 27 Aug 2023 23:37:01 +0000
Message-ID: <250885.rc1306747300@nixpkgs.nixlore.dev>
In-Reply-To: <250885.rc1306239165@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.rc1306239165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306747300
X-GitHub-Login: infinisil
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

(there is a comment below), but I renamed it to `error_writer`, also changed `check_nixpkgs` to only take an `io::Write`, internally wrapping it with `ErrorWriter`. Makes more sense that way given that it returns whether any errors were written itself.
