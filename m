From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: Use disposable EROFS for store when writableStore = false
Date: Sun, 14 Aug 2022 09:05:19 +0000
Message-ID: <181746.rc945255409@nixpkgs.nixlore.dev>
In-Reply-To: <181746.patch.438f6f17de68@nixpkgs.nixlore.dev>
References: <181746@nixpkgs.nixlore.dev> <181746.patch.438f6f17de68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181746#discussion_r945255409
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -746,6 +769,26 @@ in
> [...]
> +          without setting ${opt.writableStore} = false.
> +
> +          This causes a store image to be written to the store, which is
> +          costly, especially for the binary cache, and because of the need
> +          for more frequent garbage collection.
> +
> +          If you really need this combination, you can set ${opt.writableStore}
> +          explicitly to false, incur the cost and make this warning go away.

I'm confused about the message. Shouldn't it say "explicitly to *true*"? This paragraph essentially says "set it to false to incur the cost, otherwise we recommend to set it to false", no?
