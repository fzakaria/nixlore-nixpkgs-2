From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erofs-utils: enable running on darwin
Date: Fri, 23 Jun 2023 22:41:53 +0000
Message-ID: <239473.c1605074560@nixpkgs.nixlore.dev>
In-Reply-To: <239473@nixpkgs.nixlore.dev>
References: <239473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239473#issuecomment-1605074560
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would there be a startup time impact from making the image

Yes there would be an impact. See the original commit for more info: https://github.com/NixOS/nixpkgs/commit/afc60d017b238d0aadbaf0c77ff844388e70640b

If we can build erofs images on MacOS too, however, we could get rid of the `storeImage` in the qemu-vm which uses lib/make-disk-img.nix, producing a derivation (which is then cached). To add persistence to the Store image we could just mount an overlayfs over it (like we already do in many other places). By doing that we could get rid of this warning: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/qemu-vm.nix#L934 

Even if every test that uses a Nix Store image is a little bit slower, I think overall it would be still a big win to not cache so many mostly useless images anymore.
