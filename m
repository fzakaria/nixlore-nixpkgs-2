From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-sparsify -- libguestfs: error: cannot find any suitable libguestfs supermin, fixed or old-style appliance on LIBGUESTFS_PATH
Date: Fri, 03 Sep 2021 12:18:23 +0000
Message-ID: <112920.c912494811@nixpkgs.nixlore.dev>
In-Reply-To: <112920@nixpkgs.nixlore.dev>
References: <112920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112920#issuecomment-912494811
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem just now while using `virt-builder`, and while trying to package [supermin](https://people.redhat.com/~rjones/supermin/) to see if it would solve things, I just noticed that there is two `libguestfs` packages in nixpkgs: `libguestfs` and `libguestfs-with-appliance`. Switching to `libguestfs-with-appliance` fixed my issue. Be careful since the appliance is explicitly opted-out from Hydra, so there is some compilation to be done to install it.

I'm not sure if `supermin` can still be useful.
