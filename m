From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make sure that src/version actually refer to the declaring file
Date: Mon, 01 Nov 2021 09:06:26 +0000
Message-ID: <143234.rc740054254@nixpkgs.nixlore.dev>
In-Reply-To: <143234.rc739892578@nixpkgs.nixlore.dev>
References: <143234@nixpkgs.nixlore.dev> <143234.rc739892578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143234#discussion_r740054254
X-GitHub-Login: Ma27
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

Done
