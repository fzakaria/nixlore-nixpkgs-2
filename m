From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Thu, 14 Mar 2024 16:22:51 +0000
Message-ID: <178717.rc1525164592@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1518978226@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1518978226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1525164592
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -815,6 +815,36 @@ rec {
> [...]
> +        # Use string interpolation instead of `toString`
> +        # to interpolate path values and path-like expressions.
> +        (lib.unique (builtins.sort builtins.lessThan (map (p: "${p}") paths)))
> +      ) + "\n");
> +    in
> +    # Get the referenecs of pathListFile, but
> +    # remove the line containing the path to pathListFile
> +    (writeReferencesToFile pathListFile).overrideAttrs (previousAttrs: {

> 2\. Does `writeMultupleReferencesToFile` not duplicate e.g. `closureInfo`?

Not even close.
```
nixpkgs_timeshift (9b54fb4) [$]
❯ nix build --no-link --print-out-paths --impure --expr "let pkgs = import ./. { }; in pkgs.closureInfo { rootPaths = [ pkgs.linux ]; }"
/nix/store/sd8vsqzxhq9x4hyz3fvvggss0i4wkqvi-closure-info

nixpkgs_timeshift (9b54fb4) [$]
❯ ls -A /nix/store/sd8vsqzxhq9x4hyz3fvvggss0i4wkqvi-closure-info
registration  store-paths  total-nar-size

nixpkgs_timeshift (9b54fb4) [$]
❯ cat /nix/store/sd8vsqzxhq9x4hyz3fvvggss0i4wkqvi-closure-info/registration
/nix/store/lgkpyy1b1zzh04n8b6andg8iw8vnr07m-linux-6.6.21
sha256:0m59hwzpdbv4ihbgcbgd23a8gbn3gnzx2igsygm0a6wjyz8r0pb6
131908608

0

nixpkgs_timeshift (9b54fb4) [$]
❯ cat /nix/store/sd8vsqzxhq9x4hyz3fvvggss0i4wkqvi-closure-info/store-paths
/nix/store/lgkpyy1b1zzh04n8b6andg8iw8vnr07m-linux-6.6.21

nixpkgs_timeshift (9b54fb4) [$]
❯ cat /nix/store/sd8vsqzxhq9x4hyz3fvvggss0i4wkqvi-closure-info/total-nar-size
131908608

```
