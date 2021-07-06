From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 06 Jul 2021 21:51:35 +0000
Message-ID: <126411.rc664900947@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.799a69c96876@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.799a69c96876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r664900947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" "man" ];
>  
> +  patches = lib.optional (version == "2.2.6") ./0001-TargetConditionals.patch;

```suggestion
  patches = lib.optional stdenv.isDarwin ./0001-TargetConditionals.patch;
```
So we do not forget it that easily.
