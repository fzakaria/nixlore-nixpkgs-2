From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 17 Oct 2023 19:26:23 +0000
Message-ID: <256230.rc1362653713@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.6a0f2aedc14d@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.6a0f2aedc14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362653713
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/main.py b/pkgs/by-name/ni/nix-required-mounts/main.py
> @@ -0,0 +1,121 @@
> [...]
> +    patterns = list(chain.from_iterable(allowed_patterns[f]["paths"] for f in features))  # noqa: E501
> +
> +    roots: List[Path] = []
> +
> +    for pattern in patterns:
> +        roots.extend(Path(path) for path in glob.glob(pattern))
> +
> +    roots = sorted(set(roots))

```suggestion
    roots = sorted(set(Path(path) for pattern in patterns for path in glob.glob(pattern)))
```
