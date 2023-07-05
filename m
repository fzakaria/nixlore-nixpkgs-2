From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 22:21:35 +0000
Message-ID: <241741.rc1253711912@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1253502214@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1253502214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253711912
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, checkPhase ? null
> +, installPhase ? null
> +, enableParallelBuilding ? true
> +, meta ? { }
> +, ...
> +}@attrs:
> +
> +stdenv.mkDerivation (attrs // {

> would it look like:
> 
> ```nix
> { strictDeps ? true,  ... }@attrs:
> 
> stdenv.mkDerivation {
> ...
> } // attrs
> ```

You would need parentheses:

```nix
stdenv.mkDerivation ({
...
} // attrs)
```

Also you wouldn't need `strictDeps ? true`

This is just a suggestion, if you can't figure it out, the current way to do it is fine as well
