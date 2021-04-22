From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 16:49:56 +0000
Message-ID: <120220.rc618578099@nixpkgs.nixlore.dev>
In-Reply-To: <120220.patch.d44390ab1862@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev> <120220.patch.d44390ab1862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#discussion_r618578099
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -104,6 +104,49 @@ else
> [...]
> +
> +    leftPadName = name: against: let
> +        len = lib.max (lib.stringLength name) (lib.stringLength against);
> +      in lib.strings.fixedWidthString len " " name;
> +
> +    drvName = drv: drv.pname or drv.name;
> +    warnMismatch = drv: lib.warn ''
> +      Warning: Python version mismatch in '${name}':

`Warning:` seems unnecessary; `lib.warn` automatically prepends `warning:` (and `trace:`, but...).

```suggestion
      Python version mismatch in '${name}' detected:
```

EDIT:

```
nix-repl> lib.warn "Warning: Python version mismatch" null
trace: warning: Warning: Python version mismatch
null
```
