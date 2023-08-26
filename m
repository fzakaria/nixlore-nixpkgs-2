From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Sat, 26 Aug 2023 00:05:50 +0000
Message-ID: <250885.rc1306238004@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306238004
X-GitHub-Login: zmitchell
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

Nitpick: generally you don't see `impl` blocks split like this unless there's generic type parameters or trait bounds requiring you to do so.
