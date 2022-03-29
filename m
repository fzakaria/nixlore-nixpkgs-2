From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix mips64 abi detection when not cross compiling
Date: Tue, 29 Mar 2022 10:56:19 +0000
Message-ID: <165746.rc837338640@nixpkgs.nixlore.dev>
In-Reply-To: <165746.patch.77d6781cdc7b@nixpkgs.nixlore.dev>
References: <165746@nixpkgs.nixlore.dev> <165746.patch.77d6781cdc7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165746#discussion_r837338640
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -70,7 +70,11 @@ let
>          x86_64-solaris = "./Configure solaris64-x86_64-gcc";
>          riscv64-linux = "./Configure linux64-riscv64";

Let's keep it consistent and add a line in this attribute set instead of adding new `if` branches:

```nix
        mips64el-linux =
          if stdenv.hostPlatform.isMips64n64
          then "./Configure linux64-mips64"
          else "./Configure linux-mips64";
```
