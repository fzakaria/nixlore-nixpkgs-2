From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Mon, 07 Nov 2022 21:34:18 +0000
Message-ID: <194345.rc1015921633@nixpkgs.nixlore.dev>
In-Reply-To: <194345.patch.700e6e588e94@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.patch.700e6e588e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1015921633
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,32 @@
> [...]
> +
> +# Copy the resulting directory to "host2"
> +host2> nix-build -A hello '<nixpkgs>' \
> +  --option require-sigs false \
> +  --option trusted-substituters file:///path/to/binary-cache \
> +  --option substituters file:///path/to/binary-cache
> +/nix/store/gl5a41azbpsadfkfmbilh9yk40dh5dl0-hello-2.12.1
> +```

I found the following form helpful for both reading the source and rendering the output appropriately. With the right CSS one can better distinguish inputs and outputs. In any case, prose should be prose and not code comments, unless there is no good way around it.

Also, please make sure the examples can actually be used in full. Don't use placeholders if it can be avoided.
````suggestion
Build the cache on one machine, `host1`:

```shellSession
nix-build -E 'with import <nixpkgs> {}; mkBinaryCache { rootPaths = [hello]; }'
```

    /nix/store/cc0562q828rnjqjyfj23d5q162gb424g-binary-cache

Copy the resulting directory to the other machine, `host2`:

```shellSession
scp result host2:/tmp/hello-cache
```

Build the derivation using the flat-file binary cache on the other machine, `host2`:
```shellSession
nix-build -A hello '<nixpkgs>' \
  --option require-sigs false \
  --option trusted-substituters file:///tmp/hello-cache \
  --option substituters file:///tmp/hello-cache
/nix/store/gl5a41azbpsadfkfmbilh9yk40dh5dl0-hello-2.12.1
```
```
