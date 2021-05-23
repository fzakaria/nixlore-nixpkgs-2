From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: allow to build position-independent static executable
Date: Sun, 23 May 2021 18:21:36 +0000
Message-ID: <123989.rc637583191@nixpkgs.nixlore.dev>
In-Reply-To: <123989.rc637395054@nixpkgs.nixlore.dev>
References: <123989@nixpkgs.nixlore.dev> <123989.rc637395054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123989#discussion_r637583191
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -153,6 +153,8 @@ stdenv.mkDerivation ({
>        "--enable-add-ons"
>        "--sysconfdir=/etc"
>        "--enable-stackguard-randomization"
> +      "--enable-static-pie"
> +      "--enable-bind-now"

It looks like our hardening had `bindnow` and `relro` enabled anyway for most binaries.
