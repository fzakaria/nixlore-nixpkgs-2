From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `substituteAll` is a terrible function and we need to stop using it / fix it
Date: Sun, 16 Jun 2024 02:46:19 +0000
Message-ID: <237216.c2171021666@nixpkgs.nixlore.dev>
In-Reply-To: <237216@nixpkgs.nixlore.dev>
References: <237216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237216#issuecomment-2171021666
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any updates? Hit this today while trying to replace something containing a slash. (example: `@foo/bar@`)

Maybe we can replace `substituteAll` with something like this?
```nix
substituteV2 = {src, ...} @ args: let
  args' = builtins.removeAttrs args ["src"];
in
  pkgs.substitute {
    inherit src;
    substitutions = lib.flatten (lib.mapAttrsToList (n: v: ["--subst-var-by" n v]) args');
  };
```
