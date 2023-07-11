From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-option: update to nix 2.15
Date: Tue, 11 Jul 2023 15:12:48 +0000
Message-ID: <237442.rc1259889656@nixpkgs.nixlore.dev>
In-Reply-To: <237442.patch.38e917e4bf5f@nixpkgs.nixlore.dev>
References: <237442@nixpkgs.nixlore.dev> <237442.patch.38e917e4bf5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237442#discussion_r1259889656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.cc b/pkgs/tools/nix/nixos-option/nixos-option.cc
> @@ -168,7 +170,14 @@ const std::string appendPath(const std::string & prefix, const std::string & suf
> [...]
>  
> -bool forbiddenRecursionName(std::string name) { return (!name.empty() && name[0] == '_') || name == "haskellPackages"; }
> +bool forbiddenRecursionName(const nix::Symbol symbol, const nix::SymbolTable & symbolTable) {
> +    // note: this is created from a pointer
> +    // According to standard, it may never point to null, and hence attempts to check against nullptr are not allowed.
> +    // However, at the time of writing, I am not certain about the full implications of the omission of a nullptr check here.
> +    const std::string & name = symbolTable[symbol];
> +    # TODO: figure out why haskellPackages is not recursed here

```suggestion
    // TODO: figure out why haskellPackages is not recursed here
```
