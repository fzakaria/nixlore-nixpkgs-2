From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Tue, 23 Nov 2021 15:54:51 +0000
Message-ID: <146909.rc755269932@nixpkgs.nixlore.dev>
In-Reply-To: <146909.rc753857625@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.rc753857625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r755269932
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -0,0 +1,206 @@
> [...]
> +
> +  siteOpts = { lib, name, ... }:
> +    {
> +      options = {
> +
> +        enable = mkEnableOption "InvoicePlane web application.";
> +
> +        package = mkOption {

It isn't that I'm against a `package` option... but I do notice that having a `package` option everywhere seems to keep more and more of our users in the dark about what overlays actually are and when they should be used.

In this particular case I don't think it is overly useful. If a security fix ever comes out we need to update immediately and push that out, there are no variants of the package, etc...

Ultimately, up to you.
