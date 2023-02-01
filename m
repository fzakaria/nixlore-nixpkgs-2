From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Wed, 01 Feb 2023 10:19:20 +0000
Message-ID: <213256.rc1093024815@nixpkgs.nixlore.dev>
In-Reply-To: <213256.rc1091819402@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.rc1091819402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1093024815
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-rebuild.8 b/nixos/doc/manual/manpages/nixos-rebuild.8
> @@ -0,0 +1,454 @@
> +.Dd January 1, 1980
> +.\" nixpkgs groff will use Nixpkgs the OS in the title by default, taking it from
> +.\" doc-default-operating-system. mandoc doesn't have this register set by default,
> +.\" so we can use it as a groff/mandoc switch.
> +.ie ddoc-default-operating-system .Dt nixos-rebuild \&8 "NixOS System Manager's Manual"
> +.el .Dt nixos-rebuild 8
> +.Os NixOS

Shouldn't we fix it on that side and care about this later? `mandoc`'s `man` seems to be able to display it correctly, so we'd just need to fix groff/man-db. Or at least make it consistent between both! Also not the end of the world if it reads Nixpkgs, since it's also correct.
