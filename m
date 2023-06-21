From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-option: update to nix 2.15
Date: Wed, 21 Jun 2023 11:06:35 +0000
Message-ID: <237442.rc1236807527@nixpkgs.nixlore.dev>
In-Reply-To: <237442.rc1235304192@nixpkgs.nixlore.dev>
References: <237442@nixpkgs.nixlore.dev> <237442.rc1235304192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237442#discussion_r1236807527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.cc b/pkgs/tools/nix/nixos-option/nixos-option.cc
> @@ -168,7 +170,13 @@ const std::string appendPath(const std::string & prefix, const std::string & suf
> [...]
>  
> -bool forbiddenRecursionName(std::string name) { return (!name.empty() && name[0] == '_') || name == "haskellPackages"; }
> +bool forbiddenRecursionName(const nix::Symbol symbol, const nix::SymbolTable & symbolTable) {
> +    // note: this is created from a pointer
> +    // According to standard, it may never point to null, and hence attempts to check against nullptr are not allowed.
> +    // However, at the time of writing, I am not certain about the full implications of the omission of a nullptr check here.
> +    const std::string & name = symbolTable[symbol];
> +    return (!name.empty() && name[0] == '_') || name == "haskellPackages";

It was added with the rewrite in 59c5bfc86b75247cb48539eeaaea2a3c5f320b1d without explenation.
