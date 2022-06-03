From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Fri, 03 Jun 2022 15:49:03 +0000
Message-ID: <174072.rc889068802@nixpkgs.nixlore.dev>
In-Reply-To: <174072.rc889032960@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.rc889032960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r889068802
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbmuxd/default.nix b/pkgs/tools/misc/usbmuxd/default.nix
> @@ -1,23 +1,37 @@
> [...]
> +, libimobiledevice
> +, libusb1
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "usbmuxd";
> -  version = "unstable-2021-05-08";
> +  version = "1.1.1+date=2022-04-04";

This is an https://github.com/NixOS/rfcs/pull/107 version. I know that RFC hasn't been accepted yet, but it solves the problem of the traditional `unstable` version causing downstream `pkg-config` version checks to fail. I previously had code to manually add the last stable version but as @jtojnar pointed out that's prone to problems when people forget to update it.
