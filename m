From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 18:23:04 +0000
Message-ID: <239636.rc1248918675@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.538b3d1b3c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248918675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -235,27 +236,49 @@ class HTMLParameters(NamedTuple):
> [...]
> +        # in an easily accessible (ie, not input-file-path-dependent) location without
> +        # having to maintain a mapping structure. hashing the file and using the hash
> +        # as both the path of the final image provides both.
> +        content_hash = hashlib.sha3_256(content).hexdigest()
> +        target_name = f"{content_hash}{src_path.suffix}"
> +        target_path = self._base_path / self._html_params.media_dir / target_name
> +        with open(target_path, "wb") as f:
> +            f.write(content)

Also here:

```suggestion
        target_path.write_bytes(content)
```
