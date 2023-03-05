From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.40.16 -> 1.42.2
Date: Sun, 05 Mar 2023 16:06:37 +0000
Message-ID: <219688.rc1125692135@nixpkgs.nixlore.dev>
In-Reply-To: <219688.patch.c541bf5ee65f@nixpkgs.nixlore.dev>
References: <219688@nixpkgs.nixlore.dev> <219688.patch.c541bf5ee65f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219688#discussion_r1125692135
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/fix-paths.patch b/pkgs/tools/networking/networkmanager/fix-paths.patch
> @@ -121,14 +121,14 @@ index 49314cad2e..6d52624699 100644
> [...]
>  --- a/src/tests/client/meson.build
>  +++ b/src/tests/client/meson.build
>  @@ -6,7 +6,6 @@ test(
>     args: [
>       build_root,
>       source_root,
>  -    python.path(),
> +     '--',

Looks like the implementation is pretty ugly but it should work.

https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/commit/ec454f924c562661b94afaceee7499e734e6314e#089681658d6ce4d7dd3e1d8f800779fb1c537cf5_12_41
