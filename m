From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 11:08:52 +0000
Message-ID: <250885.rc1305523163@nixpkgs.nixlore.dev>
In-Reply-To: <250885@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1305523163
X-GitHub-Login: RaitoBezarius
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

Now that I am thinking of the structure of those checks, does this way of doing this
can enable consumption from LSP, like @oxalica or @inclyc's one?
