From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Tue, 25 Apr 2023 13:49:46 +0000
Message-ID: <120220.rc1176548939@nixpkgs.nixlore.dev>
In-Reply-To: <120220.rc1167647548@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev> <120220.rc1167647548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#discussion_r1176548939
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -104,6 +104,61 @@ else
> [...]
> +        pos = builtins.unsafeGetAttrPos (if attrs ? "pname" then "pname" else "name") attrs;
> +      in if pos == null then "" else " at ${pos.file}:${toString pos.line}:${toString pos.column}";
> +
> +    leftPadName = name: against: let
> +        len = lib.max (lib.stringLength name) (lib.stringLength against);
> +      in lib.strings.fixedWidthString len " " name;
> +
> +    drvName = drv: drv.pname or drv.name;

changed to .name and the suggestion below to lib.getName
