From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Sun, 30 Apr 2023 10:18:50 +0000
Message-ID: <229030.rc1181204270@nixpkgs.nixlore.dev>
In-Reply-To: <229030.rc1181149528@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev> <229030.rc1181149528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1181204270
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ulogd.nix b/nixos/tests/ulogd.nix
> @@ -1,9 +1,7 @@
>  import ./make-test-python.nix ({ pkgs, lib, ... }: {
>    name = "ulogd";
>  
> -  meta = with lib; {
> -    maintainers = with maintainers; [ p-h ];
> -  };
> +  meta.maintainers = [ lib.maintainers.p-h ];

> No, it is not.

The semantical quirks of nested `with` are known enough.

> There is. There are no qualifications for whether a module is "old enough" to need to switch from with maintainers; to [ maintainers.<name> ];.

In the best case, it justifies only a single `with lib.maintainers`, not a ridiculous `with lib; with maintainers;`.

(Indeed I will do this change.)

> Additionally, if your argument is that this module isn't getting more maintenance,

Clarifying a bit:
This is not getting more maintenance from __more than one person__. This is not bad per se, perhaps one maintainer is enough.

> what is the point of proactively making this change in the first place?

Uniformization.

Further, beginners (and veterans too) tend to look for existing code as template for future code.
