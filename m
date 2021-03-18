From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Switch from llvmPackages_latest to llvmPackages
Date: Thu, 18 Mar 2021 14:53:09 +0000
Message-ID: <116736.c801993326@nixpkgs.nixlore.dev>
In-Reply-To: <116736@nixpkgs.nixlore.dev>
References: <116736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116736#issuecomment-801993326
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From my understanding we cannot use the latest llvm/clang version because the ecosystem does not work with it, but why does this apply to lldb?

It doesn't apply to `lldb`, I only mind that some LLVM attributes point to `llvmPackages_latest` and others to `llvmPackages` (which is inconsistent and could cause unexpected issues). The alternative, which might be even better, would be to switch everything to `llvmPackages_latest` instead.

The important part for the Nixpkgs ecosystem is the following:
```
  llvmPackages = recurseIntoAttrs (with targetPlatform;
    if isDarwin then
      llvmPackages_7
    else if isFreeBSD then
      llvmPackages_7
    else if isLinux then
      llvmPackages_7
    else if isWasm then
      llvmPackages_8
    else
      llvmPackages_latest);
```

IMO most stuff in Nixpkgs should use `stdenv = llvmPackages.stdenv` or e.g. `llvmPackages.llvm` (instead of `llvm` - it might actually be best to move those into `pkgs/top-level/aliases.nix`).
