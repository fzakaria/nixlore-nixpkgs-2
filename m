From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use auto diskSize for make-disk-image
Date: Sat, 24 Apr 2021 02:35:43 +0000
Message-ID: <107212.c826021297@nixpkgs.nixlore.dev>
In-Reply-To: <107212@nixpkgs.nixlore.dev>
References: <107212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107212#issuecomment-826021297
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverted in https://github.com/NixOS/nixpkgs/pull/120481, but I suspect this whole PR should be reverted until the problem is resolved: the `auto` value uses the bytes on disk value from du, not the length of the file. Since most of our builders run ZFS with compression, these images fail to build.
