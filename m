From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Sat, 26 Aug 2023 00:58:01 +0000
Message-ID: <250885.rc1306272756@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306272756
X-GitHub-Login: zmitchell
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

Another point on this writer. If you wanted to make things more pure, you could separate out the various operations that could write error messages, then pass in a separate writer (doesn't need to be anything more complicated than a `Vec`) to each one. After each operation you would `std::io::copy` from the `Vec` to the main `writer` that actually does the printing.

You're obviously doing more I/O this way, but the tradeoff is that you don't have to pass around the same stateful object (`writer`) through the entire program and you could then write unit tests ensuring that error messages actually get written for various error conditions (e.g. in a test you would supply an empty `Vec` to the operation under test, run the operation, then check that `writer.empty == false`).
