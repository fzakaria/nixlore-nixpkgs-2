From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 11:05:32 +0000
Message-ID: <250885.rc1305520463@nixpkgs.nixlore.dev>
In-Reply-To: <250885@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1305520463
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/src/eval.rs b/pkgs/test/by-name/src/eval.rs
> @@ -0,0 +1,114 @@
> [...]
> +    let attrs_file = NamedTempFile::new().context("Failed to create a temporary file")?;
> +    serde_json::to_writer(&attrs_file, &nixpkgs.package_names).context(format!(
> +        "Failed to serialise the package names to the temporary path {}",
> +        attrs_file.path().display()
> +    ))?;
> +
> +    let mut nix_path = OsString::new();
> +    nix_path.push(attrs_file.path());

Please make it clear you are constructing a search path separated by `:`.
