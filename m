From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Sun, 27 Aug 2023 23:44:41 +0000
Message-ID: <250885.rc1306748394@nixpkgs.nixlore.dev>
In-Reply-To: <250885.rc1306272756@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.rc1306272756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306748394
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -0,0 +1,112 @@
> [...]
> +    let nixpkgs = Nixpkgs::new(&nixpkgs_path, writer)?;
> +
> +    if writer.empty {
> +        // Only if we could successfully parse the structure, we do the semantic checks
> +        eval::check_values(writer, &nixpkgs, extra_nix_path)?;
> +        references::check_references(writer, &nixpkgs)?;
> +    }
> +    Ok(writer.empty)

I'm not sure what you mean here. All of the functions already take a writer as an argument already, and I do pass a `Vec` in the tests to make sure each individual problem gives the expected error. I guess the tests could be for individual checks for better unit-testing, though I don't think it's very necessary here, since it's not a library meant to be re-used. Only the resulting CLI that will be used, so having the integration tests in `./tests` seem good enough to me.
