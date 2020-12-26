From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: disable kerberos support on armv6l
Date: Sat, 26 Dec 2020 16:32:03 +0000
Message-ID: <107576.rc549008791@nixpkgs.nixlore.dev>
In-Reply-To: <107576.rc549000894@nixpkgs.nixlore.dev>
References: <107576@nixpkgs.nixlore.dev> <107576.rc549000894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107576#discussion_r549008791
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -9,7 +9,7 @@
>  , autoreconfHook
>  , etcDir ? null
>  , hpnSupport ? false
> -, withKerberos ? true
> +, withKerberos ? (stdenv.hostPlatform.system != "armv6l-linux")

https://github.com/NixOS/nixpkgs/pull/107606 fixed the build, also for armv6l. Thanks for the pointer!
