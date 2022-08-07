From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: remove version parameter
Date: Sun, 07 Aug 2022 22:18:41 +0000
Message-ID: <185004.rc939729485@nixpkgs.nixlore.dev>
In-Reply-To: <185004.rc939635421@nixpkgs.nixlore.dev>
References: <185004@nixpkgs.nixlore.dev> <185004.rc939635421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185004#discussion_r939729485
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -17,22 +17,21 @@ let
> [...]
> -    inherit version;
> +    version = "2.7";
>  
>      src = fetchFromGitHub {
>        owner = "ARM-software";
>        repo = "arm-trusted-firmware";
> -      rev = "v${version}";
> +      rev = "v${finalAttrs.version}";

Wow, you're right.  Yet another footgun.
