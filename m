From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 11:51:22 +0000
Message-ID: <213256.rc1091819402@nixpkgs.nixlore.dev>
In-Reply-To: <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1091819402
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

Why are we specifying the `Os` statically? In mdoc it can be just `.Os` and mandoc would then pick the OS to display (for NixOS we'd display NixOS, but other distributions with a hypothetical nixos package could pick something else).
