From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Sun, 25 Jun 2023 08:05:34 +0000
Message-ID: <237439.rc1241083854@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1241083854
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/reference/src/main.rs b/pkgs/test/named-hierarchy/reference/src/main.rs
> @@ -0,0 +1,147 @@
> [...]
> +
> +fn resolve_reference(
> +    source: &PathBuf,
> +    line: usize,
> +    reference: PathBuf,
> +    base_dir: &PathBuf,
> +) -> Result<PathBuf> {
> +    let mut rel_to_root = source.parent().unwrap().to_path_buf();

```suggestion
    let mut rel_to_root = source.parent()?.to_path_buf();
```
