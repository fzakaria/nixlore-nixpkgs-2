From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Sun, 27 Aug 2023 22:18:18 +0000
Message-ID: <250885.rc1306731240@nixpkgs.nixlore.dev>
In-Reply-To: <250885.rc1306238004@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.rc1306238004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306731240
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/structure.rs b/pkgs/test/nixpkgs-check-by-name/src/structure.rs
> @@ -0,0 +1,149 @@
> [...]
> +        Nixpkgs::relative_dir_for_package(package_name).join(PACKAGE_NIX_FILENAME)
> +    }
> +}
> +
> +impl Nixpkgs {
> +    /// Read the structure of a Nixpkgs directory, displaying errors on the writer.
> +    /// May return early with I/O errors.
> +    pub fn new<W: io::Write>(path: &Path, writer: &mut ErrorWriter<W>) -> anyhow::Result<Nixpkgs> {

Yeah, I was thinking that too, but I intentionally split it to have a better grouping: The long initialization vs the static utility functions merely related to the type. I'd prefer to leave it like this unless there's a good reason not to do that
