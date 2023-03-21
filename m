From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.1
Date: Tue, 21 Mar 2023 14:33:19 +0000
Message-ID: <222356.rc1143486267@nixpkgs.nixlore.dev>
In-Reply-To: <222356.patch.4cd89d210706@nixpkgs.nixlore.dev>
References: <222356@nixpkgs.nixlore.dev> <222356.patch.4cd89d210706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222356#discussion_r1143486267
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glualint/default.nix b/pkgs/development/tools/glualint/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      ((type == "directory") ||
> +      (builtins.any (suffix: lib.hasSuffix suffix path) suffixAllowlist)
> +      ) &&
> +      !(builtins.any (suffix: lib.hasSuffix suffix path) suffixDenylist) &&
> +      # Simple library function to remove git related files.
> +      lib.cleanSourceFilter path type
> +    ;
> +  };

Would require ifd which kind of defeats the point and is forbidden in nixpkgs.

```suggestion
  src = fetchFromGitHub {
    owner = "FPtje";
    repo = "GLuaFixer";
    rev = "1.24.1";
    hash = "sha256-zL0GcrNihSOaw5JkDi04ipOmBq8idj2m0VCKU2J1ZbA=";
  };
```
