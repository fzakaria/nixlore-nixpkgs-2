From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml csvtool: init at 2.4
Date: Fri, 21 May 2021 16:24:27 +0000
Message-ID: <122855.rc637051086@nixpkgs.nixlore.dev>
In-Reply-To: <122855.patch.5bf438ebacfd@nixpkgs.nixlore.dev>
References: <122855@nixpkgs.nixlore.dev> <122855.patch.5bf438ebacfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122855#discussion_r637051086
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/csv/csvtool.nix b/pkgs/development/ocaml-modules/csv/csvtool.nix
> @@ -0,0 +1,16 @@
> [...]
> +then throw "csvtool is not available for OCaml ${ocaml.version}"
> +else
> +
> +buildDunePackage {
> +  pname = "csvtool";
> +  inherit (csv) src version meta;
> +
> +  propagatedBuildInputs = [ csv ocaml_lwt uutf ];

These inputs need not be propagated.
