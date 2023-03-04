From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles: optimize base and minimal profiles
Date: Sat, 04 Mar 2023 10:17:56 +0000
Message-ID: <219354.c1454689219@nixpkgs.nixlore.dev>
In-Reply-To: <219354@nixpkgs.nixlore.dev>
References: <219354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219354#issuecomment-1454689219
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can exclude the `pkgs.vim.customize` package from the netboot user image? The option using the `environment.defaultPackages` option does not seem optimal. Required to reduce the size of the `netboot` image, because if the size exceeds about 800 Mb, it stops booting.

Removing an item from a list is a classically hard problem in the NixOS module system AFAIK.
Also, it means that the inherited profiles are not as "minimal" as they could be.

I suppose we could have a base-minimal and a base and base-minimal can be used for netboot-minimal?
