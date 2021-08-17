From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SerAPI + Alectryon
Date: Tue, 17 Aug 2021 15:13:33 +0000
Message-ID: <134454.rc690469763@nixpkgs.nixlore.dev>
In-Reply-To: <134454.patch.0c7e82e299a6@nixpkgs.nixlore.dev>
References: <134454@nixpkgs.nixlore.dev> <134454.patch.0c7e82e299a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134454#discussion_r690469763
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/serapi/default.nix b/pkgs/development/coq-modules/serapi/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +let
> +  ocamlPackages =
> +    coq.ocamlPackages.overrideScope'
> +      (self: super: {
> +        ppxlib = super.ppxlib.override { version = "0.15.0"; };
> +        # the following does not work
> +        ppx_sexp_conv = super.ppx_sexp_conv.overrideAttrs (_: {

I think it may be easiest to add a new attribute to `ocamlPackages` proper for this.
