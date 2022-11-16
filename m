From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 15:27:21 +0000
Message-ID: <201441.rc1024156676@nixpkgs.nixlore.dev>
In-Reply-To: <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev> <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441#discussion_r1024156676
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -52,12 +51,16 @@
> [...]
> +, ripgrep
>  }:
>  
>  let
>    python = python3.withPackages (p: with p; [
>      pygobject3
>      setuptools
> +    markdown

This is not actually used – it is only attempting to check that `gi-docgen` is using sufficient version of markdown but that is not really possible for us, since `gi-docgen` is self-contained and there is no guarantee that the `markdown` in the environment.

I have opened https://github.com/fwupd/fwupd/pull/5263 but that still will not work without https://github.com/NixOS/nixpkgs/pull/200775.
