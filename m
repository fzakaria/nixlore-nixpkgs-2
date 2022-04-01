From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] tree-wide: fix unused installCheckPhase's (or be explicit about disabling them)
Date: Fri, 01 Apr 2022 20:33:43 +0000
Message-ID: <166730.rc840901749@nixpkgs.nixlore.dev>
In-Reply-To: <166730.patch.16427962bd17@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev> <166730.patch.16427962bd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730#discussion_r840901749
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/lldb/default.nix b/pkgs/development/compilers/llvm/14/lldb/default.nix
> @@ -141,5 +144,6 @@ stdenv.mkDerivation (rec {
>  
>    meta = llvm_meta // {
>      description = "man pages for LLDB ${version}";
> +    broken = true; # TODO: sort out python installation

i'd just remove the `lib` output because the python dir has a relative symlink to a file in lib

```
readlink -f /nix/store/x79rab8skjafp1cn6l1nmx0iwlkpwqfw-lldb-14.0.0/lib/python3.9/site-packages/lldb/_lldb.cpython-39-x86_64-linux-gnu.so
/nix/store/x79rab8skjafp1cn6l1nmx0iwlkpwqfw-lldb-14.0.0/lib/liblldb.so
```
