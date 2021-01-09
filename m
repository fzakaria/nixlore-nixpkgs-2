From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11: 11.0.0 -> 11.0.1
Date: Sat, 09 Jan 2021 20:09:17 +0000
Message-ID: <105394.rc554467437@nixpkgs.nixlore.dev>
In-Reply-To: <105394.patch.9d1816e29e87@nixpkgs.nixlore.dev>
References: <105394@nixpkgs.nixlore.dev> <105394.patch.9d1816e29e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105394#discussion_r554467437
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -6,16 +6,18 @@
>  }:
>  
>  let
> -  release_version = "11.0.0";
> -  version = release_version; # differentiating these (variables) is important for RCs
> +  release_version = "11.0.1";
> +  candidate = ""; # empty or "rcN"
> +  dash-candidate = stdenv.lib.optionalString (builtins.stringLength candidate != 0) "-${candidate}";

```suggestion
  dash-candidate = stdenv.lib.optionalString (candidate != "") "-${candidate}";
```

Shouldn't make a difference but is a bit more compact (nitpick).
