From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: 9.003.05 -> 9.004.01
Date: Thu, 31 Dec 2020 20:22:43 +0000
Message-ID: <106936.rc550685574@nixpkgs.nixlore.dev>
In-Reply-To: <106936.patch.03471b0e1c71@nixpkgs.nixlore.dev>
References: <106936@nixpkgs.nixlore.dev> <106936.patch.03471b0e1c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106936#discussion_r550685574
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
>  
>    buildFlags = [ "modules" ];
>  
> +  # r8125 has been integrated into the kernel as of v5.9.1
> +  broken = lib.versionAtLeast kernel.version "5.9.1";

I think instead of broken you should use `disable` here instead :thinking: ? Not sure.
