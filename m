From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: allow lldb to be used as vscode extension again
Date: Wed, 19 Apr 2023 09:04:17 +0000
Message-ID: <218709.rc1171044417@nixpkgs.nixlore.dev>
In-Reply-To: <218709.rc1167894668@nixpkgs.nixlore.dev>
References: <218709@nixpkgs.nixlore.dev> <218709.rc1167894668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218709#discussion_r1171044417
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -103,23 +103,23 @@ let
>  
>    toExtensionJsonEntry = ext: rec {
>      identifier = {
> -      id = ext.vscodeExtUniqueId;
> +      id = ext.vscodeExtUniqueId or (lib.head (lib.attrNames (builtins.readDir "${ext}/share/vscode/extensions")));

Where?
```
# ~/src/nixpkgs on  vsc-ext-entry                                                                                     at 11:03:04 ❄ 
; rg '= "lldb'                                                                                                                # zsh 
pkgs/development/compilers/llvm/12/lldb/default.nix
27:  pname = "lldb";
118:  pname = "lldb-manpages";

pkgs/development/compilers/llvm/9/lldb/default.nix
22:  pname = "lldb";
33:      name = "lldb-use-system-debugserver-fix.patch";

pkgs/development/compilers/llvm/11/lldb/default.nix
21:  pname = "lldb";
102:  pname = "lldb-manpages";

pkgs/development/compilers/llvm/10/lldb/default.nix
21:  pname = "lldb";
104:  pname = "lldb-manpages";

pkgs/development/compilers/llvm/rocm/default.nix
450:    targetName = "lldb";

pkgs/development/compilers/llvm/15/lldb/default.nix
33:  pname = "lldb";
164:  pname = "lldb-manpages";

pkgs/development/compilers/llvm/5/lldb/default.nix
19:  pname = "lldb";

pkgs/development/compilers/llvm/git/lldb/default.nix
28:  pname = "lldb";
121:  pname = "lldb-manpages";

pkgs/development/compilers/llvm/14/lldb/default.nix
29:  pname = "lldb";
143:  pname = "lldb-manpages";

pkgs/development/compilers/llvm/13/lldb/default.nix
28:  pname = "lldb";
134:  pname = "lldb-manpages";

pkgs/development/compilers/llvm/8/lldb/default.nix
19:  pname = "lldb";

pkgs/development/compilers/llvm/7/lldb/default.nix
19:  pname = "lldb";

pkgs/development/compilers/llvm/6/lldb/default.nix
19:  pname = "lldb";
```

Lldb is clearly machine-generated, but I do not know where it is generated.
