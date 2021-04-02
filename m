From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gettext-camomile: init at 0.4.2
Date: Fri, 02 Apr 2021 06:46:22 +0000
Message-ID: <118281.rc606098135@nixpkgs.nixlore.dev>
In-Reply-To: <118281.rc605952868@nixpkgs.nixlore.dev>
References: <118281@nixpkgs.nixlore.dev> <118281.rc605952868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118281#discussion_r606098135
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix b/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
> @@ -0,0 +1,16 @@
> [...]
> +buildDunePackage {
> +  pname = "gettext-camomile";
> +  inherit (ocaml_gettext) src version useDune2;
> +
> +  propagatedBuildInputs = [ camomile ocaml_gettext ];
> +
> +  doCheck = true;
> +  checkInputs = [ ounit ];

As `filutils` is explicitly listed there: https://github.com/gildor478/ocaml-gettext/blob/v0.4.2/test/test-camomile/dune#L7, I’ve just added it to the `checkInputs`. Thanks.
