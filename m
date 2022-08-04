From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: remove version parameter
Date: Thu, 04 Aug 2022 00:21:42 +0000
Message-ID: <185004.rc937245530@nixpkgs.nixlore.dev>
In-Reply-To: <185004.rc936600013@nixpkgs.nixlore.dev>
References: <185004@nixpkgs.nixlore.dev> <185004.rc936600013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185004#discussion_r937245530
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -33,7 +33,9 @@ let
>        owner = "ARM-software";
>        repo = "arm-trusted-firmware";
>        rev = "v${version}";
> -      sha256 = "sha256-WDJMMIWZHNqxxAKeHiZDxtPjfsfQAWsbYv+0o0PiJQs=";
> +      sha256 = {
> +        "2.7" = "sha256-WDJMMIWZHNqxxAKeHiZDxtPjfsfQAWsbYv+0o0PiJQs=";
> +      }.${version};

I just hope some future improvement to ca-derivations doesn't unfix it.  That hash is computed over only the file contents, not including `${version}`.
