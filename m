From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: fix cross-compilation
Date: Sat, 16 Sep 2023 23:10:50 +0000
Message-ID: <255546.rc1328019099@nixpkgs.nixlore.dev>
In-Reply-To: <255546.patch.8bff4b7e4058@nixpkgs.nixlore.dev>
References: <255546@nixpkgs.nixlore.dev> <255546.patch.8bff4b7e4058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255546#discussion_r1328019099
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/entr/default.nix b/pkgs/tools/misc/entr/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>    checkTarget = "test";
>    installFlags = [ "PREFIX=$(out)" ];
>  
> +  TARGET_OS =
> +    if stdenv.hostPlatform.isLinux then "Linux"
> +    else if stdenv.hostPlatform.isDarwin then "Darwin"
> +    else null;

```suggestion
  TARGET_OS = stdenv.hostPlatform.uname.system;
```
