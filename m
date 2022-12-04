From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut-bin: 3.46.2 -> 3.48.2, refactor expression, and add aarch64-darwin support
Date: Sun, 04 Dec 2022 20:36:42 +0000
Message-ID: <154838.rc1039026568@nixpkgs.nixlore.dev>
In-Reply-To: <154838.rc1039016706@nixpkgs.nixlore.dev>
References: <154838@nixpkgs.nixlore.dev> <154838.rc1039016706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154838#discussion_r1039026568
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/losslesscut-bin/build-from-windows.nix b/pkgs/applications/video/losslesscut-bin/build-from-windows.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, p7zip
> +, useMklink ? false
> +, customSymlinkCommand ? null

Let's just use `ln -s` since it is available in Cygwin.

I haven't found a way to setup Nixpkgs in recent Cygwin for tetsting, though.
