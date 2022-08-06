From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: remove version parameter
Date: Sat, 06 Aug 2022 13:08:16 +0000
Message-ID: <185004.rc939526830@nixpkgs.nixlore.dev>
In-Reply-To: <185004.rc938652286@nixpkgs.nixlore.dev>
References: <185004@nixpkgs.nixlore.dev> <185004.rc938652286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185004#discussion_r939526830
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

> Yeah, I'd like to do that, but it will break any expressions that are using it.

Right now it would also break if the assert fails.

> Do you think causing some breakage is okay in that situation?

Yes

> don't use fetchpatch here

Those are required because we need to bootstrap fetchpatch somehow but adding inline asserts like this when we have a nicer alternative is not something we must do.
