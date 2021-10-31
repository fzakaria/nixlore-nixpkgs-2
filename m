From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make sure that src/version actually refer to the declaring file
Date: Sun, 31 Oct 2021 23:34:51 +0000
Message-ID: <143234.rc739892578@nixpkgs.nixlore.dev>
In-Reply-To: <143234.patch.63185299f4c8@nixpkgs.nixlore.dev>
References: <143234@nixpkgs.nixlore.dev> <143234.patch.63185299f4c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143234#discussion_r739892578
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -309,6 +309,8 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
>    pname = "linux";
>    inherit version;
>  
> +  pos = builtins.unsafeGetAttrPos "version" args;
> +

Not sure if I'm helpful, but I was thinking you could let the caller set `pos`.

You either want to require `pos` or use `optionalAttrs` to set it only when it's actually passed: `// optionalAttrs args?pos { inherit (args) pos; }` and then allow it in the arg list.
