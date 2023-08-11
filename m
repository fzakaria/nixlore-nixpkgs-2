From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Fri, 11 Aug 2023 19:08:16 +0000
Message-ID: <248155.rc1291694429@nixpkgs.nixlore.dev>
In-Reply-To: <248155.rc1291129152@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.rc1291129152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1291694429
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildDunePackage rec {
> +  pname = "ocaml-protoc-plugin";
> +  version = "4.3.1";
> +
> +  duneVersion = "3";
> +
> +  minimalOcamlVersion = "4.13";
> +

No, the `minimalOCamlVersion` attribute is misspelled so is not use, neither at evaluation time nor at build time. So it’s simpler to just leave it out.

Explicitly setting `duneVersion` to its default value is strange. It’s a way of asserting that this won’t work with dune 4.
