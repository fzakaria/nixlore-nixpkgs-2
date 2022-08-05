From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: remove version parameter
Date: Fri, 05 Aug 2022 09:51:26 +0000
Message-ID: <185004.rc938652286@nixpkgs.nixlore.dev>
In-Reply-To: <185004.patch.65e4d135543d@nixpkgs.nixlore.dev>
References: <185004@nixpkgs.nixlore.dev> <185004.patch.65e4d135543d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185004#discussion_r938652286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -33,7 +33,7 @@ let
>        owner = "ARM-software";
>        repo = "arm-trusted-firmware";
>        rev = "v${version}";
> -      sha256 = "sha256-WDJMMIWZHNqxxAKeHiZDxtPjfsfQAWsbYv+0o0PiJQs=";
> +      sha256 = assert version=="2.7"; "sha256-WDJMMIWZHNqxxAKeHiZDxtPjfsfQAWsbYv+0o0PiJQs=";

thats really ugly. If the version should not be overwritten why don't we remove the version input in line 20?
