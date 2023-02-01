From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Wed, 01 Feb 2023 16:16:07 +0000
Message-ID: <213256.rc1093443463@nixpkgs.nixlore.dev>
In-Reply-To: <213256.rc1091819402@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.rc1091819402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1093443463
X-GitHub-Login: pennae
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

we could, but messing with groff is not something we feel comfortable with for just these manpages. the docbook-generated pages hardcoded everything too, so using a fixes Os here seemed preferrable to causing a world rebuild. having groff show Nixpkgs is fine with us fwiw, we just wanted to keep presentation *mostly* the same.

undecided on this tbh. either is fine, though we'd lean towards doing this some other time (preferentially by dropping the NixOS string and changing site.tmac to look for `/etc/NIXOS` and switch based on that?)
