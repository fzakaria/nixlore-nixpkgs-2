From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 14:24:41 +0000
Message-ID: <250885.rc1305732114@nixpkgs.nixlore.dev>
In-Reply-To: <250885.rc1305523163@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.rc1305523163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1305732114
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/src/eval.rs b/pkgs/test/by-name/src/eval.rs
> @@ -0,0 +1,114 @@
> [...]
> +                if let Some(call_package_file) = &attribute_info.call_package_file {
> +                    &absolute_package_file == call_package_file
> +                } else {
> +                    false
> +                };
> +
> +            if !is_expected_file {
> +                writer.write(&format!(

This could be a future goal, but for now I'd like to keep it internal without a stable API, as [indicated in the RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#pr-1-the-directory-structure).

Note that I do describe the current API of the tool in [the readme](https://github.com/tweag/nixpkgs/tree/spp-1a/pkgs/test/by-name#api) (intended for CI), while mentioning that it may change over time.
